// Native BF16 divider, using 8-bit significands instead of FP32 arithmetic.
// Operand normalization is followed by a bounded 24/8 integer quotient and
// exact remainder-based guard/sticky rounding in all four rounding modes.
// This is a research RTL prototype; validate flags against SoftFloat before
// claiming full IEEE-754 exception behavior.

module bf16_div_comb (
    input wire [15:0] opa,
    input wire [15:0] opb,
    input wire [1:0] rmode,
    output reg [15:0] result,
    output reg invalid,
    output reg div_by_zero,
    output reg inexact,
    output reg overflow,
    output reg underflow
);
    wire sign = opa[15] ^ opb[15];
    wire [7:0] expa = opa[14:7];
    wire [7:0] expb = opb[14:7];
    wire [6:0] fra = opa[6:0];
    wire [6:0] frb = opb[6:0];
    wire a_nan = (&expa) && (|fra);
    wire b_nan = (&expb) && (|frb);
    wire a_inf = (&expa) && !(|fra);
    wire b_inf = (&expb) && !(|frb);
    wire a_zero = !(|opa[14:0]);
    wire b_zero = !(|opb[14:0]);

    reg [7:0] sig_a, sig_b, norm_a, norm_b;
    reg [3:0] highest_a, highest_b;
    reg [23:0] numerator;
    reg [15:0] quotient;
    reg [7:0] remainder;
    reg signed [11:0] ea, eb, unbiased_exp, shift;
    reg signed [11:0] encoded_exp;
    reg [15:0] truncated;
    reg [8:0] rounded;
    reg guard_bit, sticky_bit, round_up;
    reg tiny_before_round, beyond_max;
    integer i;

    always @* begin
        result = 16'h0000;
        invalid = 0;
        div_by_zero = 0;
        inexact = 0;
        overflow = 0;
        underflow = 0;
        sig_a = {expa != 0, fra};
        sig_b = {expb != 0, frb};
        norm_a = 0;
        norm_b = 0;
        highest_a = 0;
        highest_b = 0;
        numerator = 0;
        quotient = 0;
        remainder = 0;
        ea = (expa == 0) ? -12'sd126 : $signed({4'b0, expa}) - 12'sd127;
        eb = (expb == 0) ? -12'sd126 : $signed({4'b0, expb}) - 12'sd127;
        unbiased_exp = 0;
        encoded_exp = 0;
        shift = 0;
        truncated = 0;
        rounded = 0;
        guard_bit = 0;
        sticky_bit = 0;
        round_up = 0;
        tiny_before_round = 0;
        beyond_max = 0;

        if (a_nan || b_nan) begin
            result = 16'h7fc0;
            invalid = (a_nan && !fra[6]) || (b_nan && !frb[6]);
        end else if ((a_zero && b_zero) || (a_inf && b_inf)) begin
            result = 16'h7fc0;
            invalid = 1;
        end else if (a_inf || b_zero) begin
            result = {sign, 8'hff, 7'h00};
            div_by_zero = b_zero && !a_inf;
        end else if (a_zero || b_inf) begin
            result = {sign, 15'b0};
        end else begin
            for (i = 0; i < 8; i = i + 1) begin
                if (sig_a[i]) highest_a = i;
                if (sig_b[i]) highest_b = i;
            end
            norm_a = sig_a << (7 - highest_a);
            norm_b = sig_b << (7 - highest_b);
            // normalized significand ratio is [1, 2). Determine its true
            // exponent, including the case where norm_a < norm_b.
            unbiased_exp = ea - eb + $signed({8'b0, highest_a}) -
                           $signed({8'b0, highest_b});
            if (norm_a < norm_b)
                unbiased_exp = unbiased_exp - 12'sd1;

            // 16-bit fixed-point quotient with its most significant set bit
            // at bit 15. The remainder preserves all bits beyond bit zero.
            numerator = {16'b0, norm_a} << ((norm_a < norm_b) ? 16 : 15);
            quotient = numerator / norm_b;
            remainder = numerator % norm_b;
            tiny_before_round = unbiased_exp < -12'sd126;
            shift = tiny_before_round ? (8 - 12'sd126 - unbiased_exp) : 12'sd8;
            encoded_exp = unbiased_exp + 12'sd127;
            truncated = quotient >> shift;
            if (shift > 0 && shift <= 16)
                guard_bit = quotient[shift - 1];
            sticky_bit = (remainder != 0);
            for (i = 0; i < 16; i = i + 1)
                if (i < shift - 1 && quotient[i]) sticky_bit = 1;

            inexact = guard_bit || sticky_bit;
            case (rmode)
                2'd0: round_up = guard_bit && (sticky_bit || truncated[0]);
                2'd1: round_up = 0;
                2'd2: round_up = !sign && inexact;
                2'd3: round_up = sign && inexact;
            endcase
            rounded = {1'b0, truncated[7:0]} + round_up;
            beyond_max = (unbiased_exp > 12'sd127) ||
                         (unbiased_exp == 12'sd127 &&
                          truncated[7:0] == 8'hff && inexact);

            if (tiny_before_round) begin
                if (rounded[7])
                    result = {sign, 8'h01, 7'h00};
                else
                    result = {sign, 8'h00, rounded[6:0]};
                underflow = inexact && (result[14:7] == 0);
            end else begin
                if (rounded[8]) begin
                    encoded_exp = encoded_exp + 12'sd1;
                    rounded = rounded >> 1;
                end
                if (encoded_exp >= 12'sd255) begin
                    if (rmode == 2'd0 ||
                        (rmode == 2'd2 && !sign) ||
                        (rmode == 2'd3 && sign))
                        result = {sign, 8'hff, 7'h00};
                    else
                        result = {sign, 8'hfe, 7'h7f};
                end else begin
                    result = {sign, encoded_exp[7:0], rounded[6:0]};
                end
                if (beyond_max || encoded_exp >= 12'sd255) begin
                    overflow = 1;
                    inexact = 1;
                end
            end
        end
    end
endmodule

`ifdef BF16_DIV_SINGLE_STAGE
// ---------------------------------------------------------------------------
// Original (midterm) version: the whole divide happens between edges 1 and 2;
// stages 3 and 4 only re-register the result. Kept for before/after PPA
// comparison: synthesize/simulate with +define+BF16_DIV_SINGLE_STAGE.
// ---------------------------------------------------------------------------
// Same four-edge latency and one-operation-per-clock throughput as our native
// BF16 multiplier. Stage 1 captures inputs, stage 2 performs the calculation,
// and stages 3 and 4 align the result with the wrapper's output pipeline.
module bf16_div_pipeline (
    input wire clk,
    input wire [15:0] opa,
    input wire [15:0] opb,
    input wire [1:0] rmode,
    output reg [15:0] result,
    output reg invalid,
    output reg div_by_zero,
    output reg inexact,
    output reg overflow,
    output reg underflow
);
    reg [15:0] opa_r, opb_r;
    reg [1:0] rmode_r;
    wire [15:0] comb_result;
    wire comb_invalid, comb_div_by_zero, comb_inexact;
    wire comb_overflow, comb_underflow;
    reg [20:0] stage2, stage3;

    bf16_div_comb u_div (
        .opa(opa_r), .opb(opb_r), .rmode(rmode_r),
        .result(comb_result), .invalid(comb_invalid),
        .div_by_zero(comb_div_by_zero), .inexact(comb_inexact),
        .overflow(comb_overflow), .underflow(comb_underflow)
    );

    always @(posedge clk) begin
        opa_r <= opa;
        opb_r <= opb;
        rmode_r <= rmode;
        stage2 <= {comb_invalid, comb_div_by_zero, comb_inexact,
                   comb_overflow, comb_underflow, comb_result};
        stage3 <= stage2;
        {invalid, div_by_zero, inexact, overflow, underflow, result} <= stage3;
    end
endmodule
`elsif BF16_DIV_RESTORING
// ---------------------------------------------------------------------------
// Variant B (restoring divider): pipelined with an explicit restoring divider.
// Bit-exact and ~30% smaller than the original, but each quotient bit is a
// serial 9-bit subtract, so its first stage is slower than DC's DW_div.
// Kept for comparison: +define+BF16_DIV_RESTORING.
//
// Same interface, four-edge latency and one-operation-per-clock throughput as
// the original, but the work is spread over the three register-to-register
// windows instead of all landing between edges 1 and 2:
//
//   edge 1 -> 2 : special cases, operand normalization, exponent, and the
//                 first Q_A quotient bits
//   edge 2 -> 3 : the next Q_B quotient bits
//   edge 3 -> 4 : the last 16-Q_A-Q_B quotient bits, then guard/sticky,
//                 rounding (all four modes), overflow/underflow and packing
//
// The original "numerator / norm_b" and "numerator % norm_b" are replaced by
// an explicit restoring divider so the 16 quotient bits can be split across
// stages. With normalized 8-bit significands a and b (MSB set), the original
// computes q = floor(a' * 2^15 / b) and r = a' * 2^15 mod b, where
// a' = a (if a >= b) or 2a (if a < b); a' is in [b, 2b), so q is exactly 16
// bits with q[15] = 1, and each further bit is one 9-bit compare/subtract.
// Results are bit-identical to the single-stage version.
// ---------------------------------------------------------------------------
module bf16_div_pipeline #(
    parameter integer Q_A = 6,   // quotient bits produced in edge 1 -> 2 (>= 1)
    parameter integer Q_B = 6    // quotient bits produced in edge 2 -> 3
) (
    input wire clk,
    input wire [15:0] opa,
    input wire [15:0] opb,
    input wire [1:0] rmode,
    output reg [15:0] result,
    output reg invalid,
    output reg div_by_zero,
    output reg inexact,
    output reg overflow,
    output reg underflow
);
    localparam integer Q_C = 16 - Q_A - Q_B;   // quotient bits in edge 3 -> 4

    // ---------------- edge 1: input registers ----------------
    reg [15:0] opa_r, opb_r;
    reg [1:0]  rmode_r;
    always @(posedge clk) begin
        opa_r   <= opa;
        opb_r   <= opb;
        rmode_r <= rmode;
    end

    // ---------------- edge 1 -> 2: classify, normalize, first bits ----------
    wire       sign_a  = opa_r[15] ^ opb_r[15];
    wire [7:0] expa    = opa_r[14:7];
    wire [7:0] expb    = opb_r[14:7];
    wire [6:0] fra     = opa_r[6:0];
    wire [6:0] frb     = opb_r[6:0];
    wire a_nan  = (&expa) && (|fra);
    wire b_nan  = (&expb) && (|frb);
    wire a_inf  = (&expa) && !(|fra);
    wire b_inf  = (&expb) && !(|frb);
    wire a_zero = !(|opa_r[14:0]);
    wire b_zero = !(|opb_r[14:0]);

    reg        sp_a;              // special-case result (no arithmetic needed)
    reg [15:0] sp_result_a;
    reg        sp_invalid_a, sp_dbz_a;
    reg [7:0]  sig_a, sig_b, norm_a, norm_b;
    reg [3:0]  highest_a, highest_b;
    reg [8:0]  a_prime;
    reg signed [11:0] ea, eb, uexp_a;
    reg [8:0]  r_a;               // partial remainder (always < norm_b)
    reg [15:0] q_a;               // quotient bits so far (upper Q_A valid)
    integer i, k;

    always @* begin
        sp_a = 1'b1;
        sp_result_a = 16'h0000;
        sp_invalid_a = 1'b0;
        sp_dbz_a = 1'b0;
        if (a_nan || b_nan) begin
            sp_result_a  = 16'h7fc0;
            sp_invalid_a = (a_nan && !fra[6]) || (b_nan && !frb[6]);
        end else if ((a_zero && b_zero) || (a_inf && b_inf)) begin
            sp_result_a  = 16'h7fc0;
            sp_invalid_a = 1'b1;
        end else if (a_inf || b_zero) begin
            sp_result_a = {sign_a, 8'hff, 7'h00};
            sp_dbz_a    = b_zero && !a_inf;
        end else if (a_zero || b_inf) begin
            sp_result_a = {sign_a, 15'b0};
        end else begin
            sp_a = 1'b0;
        end

        sig_a = {expa != 0, fra};
        sig_b = {expb != 0, frb};
        highest_a = 0;
        highest_b = 0;
        for (i = 0; i < 8; i = i + 1) begin
            if (sig_a[i]) highest_a = i;
            if (sig_b[i]) highest_b = i;
        end
        norm_a = sig_a << (7 - highest_a);
        norm_b = sig_b << (7 - highest_b);
        ea = (expa == 0) ? -12'sd126 : $signed({4'b0, expa}) - 12'sd127;
        eb = (expb == 0) ? -12'sd126 : $signed({4'b0, expb}) - 12'sd127;
        uexp_a = ea - eb + $signed({8'b0, highest_a}) - $signed({8'b0, highest_b});
        if (norm_a < norm_b) begin
            uexp_a  = uexp_a - 12'sd1;
            a_prime = {norm_a, 1'b0};
        end else begin
            a_prime = {1'b0, norm_a};
        end

        // quotient bit 15 is always 1 because a_prime is in [norm_b, 2*norm_b)
        q_a = 16'h0000;
        q_a[15] = 1'b1;
        r_a = a_prime - {1'b0, norm_b};
        for (k = 14; k > 15 - Q_A; k = k - 1) begin
            r_a = {r_a[7:0], 1'b0};
            if (r_a >= {1'b0, norm_b}) begin
                q_a[k] = 1'b1;
                r_a = r_a - {1'b0, norm_b};
            end
        end
    end

    reg        sp_b, sp_invalid_b, sp_dbz_b, sign_b;
    reg [15:0] sp_result_b;
    reg [1:0]  rmode_b;
    reg signed [11:0] uexp_b;
    reg [7:0]  norm_b_b, r_b_in;
    reg [15:0] q_b_in;
    always @(posedge clk) begin
        sp_b         <= sp_a;
        sp_result_b  <= sp_result_a;
        sp_invalid_b <= sp_invalid_a;
        sp_dbz_b     <= sp_dbz_a;
        sign_b       <= sign_a;
        rmode_b      <= rmode_r;
        uexp_b       <= uexp_a;
        norm_b_b     <= norm_b;
        r_b_in       <= r_a[7:0];
        q_b_in       <= q_a;
    end

    // ---------------- edge 2 -> 3: middle quotient bits ----------------
    reg [8:0]  r_b;
    reg [15:0] q_b;
    always @* begin
        q_b = q_b_in;
        r_b = {1'b0, r_b_in};
        for (k = 15 - Q_A; k > 15 - Q_A - Q_B; k = k - 1) begin
            r_b = {r_b[7:0], 1'b0};
            if (r_b >= {1'b0, norm_b_b}) begin
                q_b[k] = 1'b1;
                r_b = r_b - {1'b0, norm_b_b};
            end
        end
    end

    reg        sp_c, sp_invalid_c, sp_dbz_c, sign_c;
    reg [15:0] sp_result_c;
    reg [1:0]  rmode_c;
    reg signed [11:0] uexp_c;
    reg [7:0]  norm_b_c, r_c_in;
    reg [15:0] q_c_in;
    always @(posedge clk) begin
        sp_c         <= sp_b;
        sp_result_c  <= sp_result_b;
        sp_invalid_c <= sp_invalid_b;
        sp_dbz_c     <= sp_dbz_b;
        sign_c       <= sign_b;
        rmode_c      <= rmode_b;
        uexp_c       <= uexp_b;
        norm_b_c     <= norm_b_b;
        r_c_in       <= r_b[7:0];
        q_c_in       <= q_b;
    end

    // ---------------- edge 3 -> 4: last bits, round, pack ----------------
    reg [8:0]  r_c;
    reg [15:0] quotient;
    reg signed [11:0] shift, encoded_exp;
    reg [15:0] truncated;
    reg [8:0]  rounded;
    reg guard_bit, sticky_bit, round_up, tiny_before_round, beyond_max;
    reg [15:0] res_n;
    reg inv_n, dbz_n, inx_n, ovf_n, unf_n;
    always @* begin
        quotient = q_c_in;
        r_c = {1'b0, r_c_in};
        for (k = 15 - Q_A - Q_B; k >= 0; k = k - 1) begin
            r_c = {r_c[7:0], 1'b0};
            if (r_c >= {1'b0, norm_b_c}) begin
                quotient[k] = 1'b1;
                r_c = r_c - {1'b0, norm_b_c};
            end
        end

        res_n = 16'h0000;
        inv_n = 1'b0; dbz_n = 1'b0; inx_n = 1'b0; ovf_n = 1'b0; unf_n = 1'b0;
        shift = 0; encoded_exp = 0; truncated = 0; rounded = 0;
        guard_bit = 0; sticky_bit = 0; round_up = 0;
        tiny_before_round = 0; beyond_max = 0;

        if (sp_c) begin
            res_n = sp_result_c;
            inv_n = sp_invalid_c;
            dbz_n = sp_dbz_c;
        end else begin
            tiny_before_round = uexp_c < -12'sd126;
            shift = tiny_before_round ? (8 - 12'sd126 - uexp_c) : 12'sd8;
            encoded_exp = uexp_c + 12'sd127;
            truncated = quotient >> shift;
            if (shift > 0 && shift <= 16)
                guard_bit = quotient[shift - 1];
            sticky_bit = (r_c[7:0] != 0);
            for (i = 0; i < 16; i = i + 1)
                if (i < shift - 1 && quotient[i]) sticky_bit = 1;

            inx_n = guard_bit || sticky_bit;
            case (rmode_c)
                2'd0: round_up = guard_bit && (sticky_bit || truncated[0]);
                2'd1: round_up = 0;
                2'd2: round_up = !sign_c && inx_n;
                2'd3: round_up = sign_c && inx_n;
            endcase
            rounded = {1'b0, truncated[7:0]} + round_up;
            beyond_max = (uexp_c > 12'sd127) ||
                         (uexp_c == 12'sd127 && truncated[7:0] == 8'hff && inx_n);

            if (tiny_before_round) begin
                if (rounded[7])
                    res_n = {sign_c, 8'h01, 7'h00};
                else
                    res_n = {sign_c, 8'h00, rounded[6:0]};
                unf_n = inx_n && (res_n[14:7] == 0);
            end else begin
                if (rounded[8]) begin
                    encoded_exp = encoded_exp + 12'sd1;
                    rounded = rounded >> 1;
                end
                if (encoded_exp >= 12'sd255) begin
                    if (rmode_c == 2'd0 || (rmode_c == 2'd2 && !sign_c) ||
                        (rmode_c == 2'd3 && sign_c))
                        res_n = {sign_c, 8'hff, 7'h00};
                    else
                        res_n = {sign_c, 8'hfe, 7'h7f};
                end else begin
                    res_n = {sign_c, encoded_exp[7:0], rounded[6:0]};
                end
                if (beyond_max || encoded_exp >= 12'sd255) begin
                    ovf_n = 1'b1;
                    inx_n = 1'b1;
                end
            end
        end
    end

    // ---------------- edge 4: output registers ----------------
    always @(posedge clk) begin
        result      <= res_n;
        invalid     <= inv_n;
        div_by_zero <= dbz_n;
        inexact     <= inx_n;
        overflow    <= ovf_n;
        underflow   <= unf_n;
    end
endmodule
`else
// ---------------------------------------------------------------------------
// Pipelined divider, default (final-project optimization 1).
//
// Digit sizes are set by macros (defaults below reproduce the measured
// 8 + 8 split): BF16_DIV_D1 quotient bits in edge 1 -> 2 (1..8), BF16_DIV_D2
// in edge 2 -> 3, and the remaining D3 = 16 - D1 - D2 in edge 3 -> 4 before
// rounding. Any split is bit-identical; only timing/area change.
//
// Same interface, four-edge latency and one-op-per-clock throughput as the
// original, but the 16-bit quotient is computed as two 8-bit "digits" of long
// division in different pipeline windows, each with a small 16/8 divide that
// Design Compiler implements with its fast DesignWare divider:
//
//   edge 1 -> 2 : special cases, normalization, exponent,
//                 q1 = (a' * 2^7) / b,  r1 = (a' * 2^7) % b      (8 bits)
//   edge 2 -> 3 : q2 = (r1 * 2^8) / b,  r2 = (r1 * 2^8) % b      (8 bits)
//   edge 3 -> 4 : guard/sticky, rounding (4 modes), flags, packing
//
// With a' = a or 2a (a' in [b, 2b)), the original computes
// q = floor(a' * 2^15 / b). Since a' * 2^15 = (q1*b + r1) * 2^8,
// q = q1 * 2^8 + floor(r1 * 2^8 / b) and the remainder is r2: bit-identical.
// ---------------------------------------------------------------------------
`ifndef BF16_DIV_D1
`define BF16_DIV_D1 8
`endif
`ifndef BF16_DIV_D2
`define BF16_DIV_D2 8
`endif
module bf16_div_pipeline #(
    parameter integer D1 = `BF16_DIV_D1,
    parameter integer D2 = `BF16_DIV_D2
) (
    input wire clk,
    input wire [15:0] opa,
    input wire [15:0] opb,
    input wire [1:0] rmode,
    output reg [15:0] result,
    output reg invalid,
    output reg div_by_zero,
    output reg inexact,
    output reg overflow,
    output reg underflow
);
    localparam integer D3 = 16 - D1 - D2;
    // ---------------- edge 1: input registers ----------------
    reg [15:0] opa_r, opb_r;
    reg [1:0]  rmode_r;
    always @(posedge clk) begin
        opa_r   <= opa;
        opb_r   <= opb;
        rmode_r <= rmode;
    end

    // ---------------- edge 1 -> 2: classify, normalize, first digit -------
    wire       sign_a  = opa_r[15] ^ opb_r[15];
    wire [7:0] expa    = opa_r[14:7];
    wire [7:0] expb    = opb_r[14:7];
    wire [6:0] fra     = opa_r[6:0];
    wire [6:0] frb     = opb_r[6:0];
    wire a_nan  = (&expa) && (|fra);
    wire b_nan  = (&expb) && (|frb);
    wire a_inf  = (&expa) && !(|fra);
    wire b_inf  = (&expb) && !(|frb);
    wire a_zero = !(|opa_r[14:0]);
    wire b_zero = !(|opb_r[14:0]);

    reg        sp_a;
    reg [15:0] sp_result_a;
    reg        sp_invalid_a, sp_dbz_a;
    reg [7:0]  sig_a, sig_b, norm_a, norm_b;
    reg [3:0]  highest_a, highest_b;
    reg [8:0]  a_prime;
    reg signed [11:0] ea, eb, uexp_a;
    reg [15:0] num1, q1;
    reg [7:0]  r1;
    integer i;

    always @* begin
        sp_a = 1'b1;
        sp_result_a = 16'h0000;
        sp_invalid_a = 1'b0;
        sp_dbz_a = 1'b0;
        if (a_nan || b_nan) begin
            sp_result_a  = 16'h7fc0;
            sp_invalid_a = (a_nan && !fra[6]) || (b_nan && !frb[6]);
        end else if ((a_zero && b_zero) || (a_inf && b_inf)) begin
            sp_result_a  = 16'h7fc0;
            sp_invalid_a = 1'b1;
        end else if (a_inf || b_zero) begin
            sp_result_a = {sign_a, 8'hff, 7'h00};
            sp_dbz_a    = b_zero && !a_inf;
        end else if (a_zero || b_inf) begin
            sp_result_a = {sign_a, 15'b0};
        end else begin
            sp_a = 1'b0;
        end

        sig_a = {expa != 0, fra};
        sig_b = {expb != 0, frb};
        highest_a = 0;
        highest_b = 0;
        for (i = 0; i < 8; i = i + 1) begin
            if (sig_a[i]) highest_a = i;
            if (sig_b[i]) highest_b = i;
        end
        norm_a = sig_a << (7 - highest_a);
        norm_b = sig_b << (7 - highest_b);
        ea = (expa == 0) ? -12'sd126 : $signed({4'b0, expa}) - 12'sd127;
        eb = (expb == 0) ? -12'sd126 : $signed({4'b0, expb}) - 12'sd127;
        uexp_a = ea - eb + $signed({8'b0, highest_a}) - $signed({8'b0, highest_b});
        if (norm_a < norm_b) begin
            uexp_a  = uexp_a - 12'sd1;
            a_prime = {norm_a, 1'b0};
        end else begin
            a_prime = {1'b0, norm_a};
        end
        // norm_b is 0 only for special cases, whose result does not use q1/r1;
        // force a non-zero divisor so simulation never divides by zero.
        // digit 1: q1 = floor(a' * 2^(D1-1) / b) has exactly D1 bits
        num1 = {7'b0, a_prime} << (D1 - 1);
        q1 = num1 / ((norm_b == 0) ? 8'd1 : norm_b);
        r1 = num1 % ((norm_b == 0) ? 8'd1 : norm_b);
    end

    reg        sp_b, sp_invalid_b, sp_dbz_b, sign_b;
    reg [15:0] sp_result_b;
    reg [1:0]  rmode_b;
    reg signed [11:0] uexp_b;
    reg [7:0]  norm_b_b, r1_b;
    reg [15:0] q1_b;
    always @(posedge clk) begin
        sp_b         <= sp_a;
        sp_result_b  <= sp_result_a;
        sp_invalid_b <= sp_invalid_a;
        sp_dbz_b     <= sp_dbz_a;
        sign_b       <= sign_a;
        rmode_b      <= rmode_r;
        uexp_b       <= uexp_a;
        norm_b_b     <= (norm_b == 0) ? 8'd1 : norm_b;
        q1_b         <= q1;
        r1_b         <= r1;
    end

    // ---------------- edge 2 -> 3: second digit ----------------
    wire [15:0] num2 = {8'b0, r1_b} << D2;
    wire [15:0] q2   = num2 / norm_b_b;
    wire [7:0]  r2   = num2 % norm_b_b;

    reg        sp_c, sp_invalid_c, sp_dbz_c, sign_c;
    reg [15:0] sp_result_c;
    reg [1:0]  rmode_c;
    reg signed [11:0] uexp_c;
    reg [15:0] q12_c;          // digits 1 and 2, already shifted into place
    reg [7:0]  r2_c, norm_b_c;
    always @(posedge clk) begin
        sp_c         <= sp_b;
        sp_result_c  <= sp_result_b;
        sp_invalid_c <= sp_invalid_b;
        sp_dbz_c     <= sp_dbz_b;
        sign_c       <= sign_b;
        rmode_c      <= rmode_b;
        uexp_c       <= uexp_b;
        q12_c        <= (q1_b << (D2 + D3)) | (q2 << D3);
        r2_c         <= r2;
        norm_b_c     <= norm_b_b;
    end

    // ---------------- edge 3 -> 4: third digit, round, pack ----------------
    // With D3 = 0 there is no third digit. Mathematically r2 / b = 0 and
    // r2 % b = r2 (since r2 < b), but synthesis cannot prove r2 < b and would
    // build a full, useless divider, so the empty digit is generated away.
    wire [15:0] q3;
    wire [7:0]  r3;
    generate
        if (D3 > 0) begin : g_digit3
            wire [15:0] num3 = {8'b0, r2_c} << D3;
            assign q3 = num3 / norm_b_c;
            assign r3 = num3 % norm_b_c;
        end else begin : g_no_digit3
            assign q3 = 16'd0;
            assign r3 = r2_c;
        end
    endgenerate
    wire [15:0] quotient = q12_c | q3;
    wire        rem_nz   = (r3 != 0);
    reg signed [11:0] shift, encoded_exp;
    reg [15:0] truncated;
    reg [8:0]  rounded;
    reg guard_bit, sticky_bit, round_up, tiny_before_round, beyond_max;
    reg [15:0] res_n;
    reg inv_n, dbz_n, inx_n, ovf_n, unf_n;
    always @* begin
        res_n = 16'h0000;
        inv_n = 1'b0; dbz_n = 1'b0; inx_n = 1'b0; ovf_n = 1'b0; unf_n = 1'b0;
        shift = 0; encoded_exp = 0; truncated = 0; rounded = 0;
        guard_bit = 0; sticky_bit = 0; round_up = 0;
        tiny_before_round = 0; beyond_max = 0;

        if (sp_c) begin
            res_n = sp_result_c;
            inv_n = sp_invalid_c;
            dbz_n = sp_dbz_c;
        end else begin
            tiny_before_round = uexp_c < -12'sd126;
            shift = tiny_before_round ? (8 - 12'sd126 - uexp_c) : 12'sd8;
            encoded_exp = uexp_c + 12'sd127;
            truncated = quotient >> shift;
            if (shift > 0 && shift <= 16)
                guard_bit = quotient[shift - 1];
            sticky_bit = rem_nz;
            for (i = 0; i < 16; i = i + 1)
                if (i < shift - 1 && quotient[i]) sticky_bit = 1;

            inx_n = guard_bit || sticky_bit;
            case (rmode_c)
                2'd0: round_up = guard_bit && (sticky_bit || truncated[0]);
                2'd1: round_up = 0;
                2'd2: round_up = !sign_c && inx_n;
                2'd3: round_up = sign_c && inx_n;
            endcase
            rounded = {1'b0, truncated[7:0]} + round_up;
            beyond_max = (uexp_c > 12'sd127) ||
                         (uexp_c == 12'sd127 && truncated[7:0] == 8'hff && inx_n);

            if (tiny_before_round) begin
                if (rounded[7])
                    res_n = {sign_c, 8'h01, 7'h00};
                else
                    res_n = {sign_c, 8'h00, rounded[6:0]};
                unf_n = inx_n && (res_n[14:7] == 0);
            end else begin
                if (rounded[8]) begin
                    encoded_exp = encoded_exp + 12'sd1;
                    rounded = rounded >> 1;
                end
                if (encoded_exp >= 12'sd255) begin
                    if (rmode_c == 2'd0 || (rmode_c == 2'd2 && !sign_c) ||
                        (rmode_c == 2'd3 && sign_c))
                        res_n = {sign_c, 8'hff, 7'h00};
                    else
                        res_n = {sign_c, 8'hfe, 7'h7f};
                end else begin
                    res_n = {sign_c, encoded_exp[7:0], rounded[6:0]};
                end
                if (beyond_max || encoded_exp >= 12'sd255) begin
                    ovf_n = 1'b1;
                    inx_n = 1'b1;
                end
            end
        end
    end

    // ---------------- edge 4: output registers ----------------
    always @(posedge clk) begin
        result      <= res_n;
        invalid     <= inv_n;
        div_by_zero <= dbz_n;
        inexact     <= inx_n;
        overflow    <= ovf_n;
        underflow   <= unf_n;
    end
endmodule
`endif
