// Equivalence check: pipelined bf16_div_pipeline vs. the original single-stage
// combinational bf16_div_comb, bit for bit on result and all five flags.
// One new operation per clock; results compared 4 rising edges later.
//   Phase 1: every significand pair (128 x 128) at boundary exponent pairs
//   Phase 2: every exponent pair (256 x 256) with random significands
//   Phase 3: fully random operands
// Rounding mode and signs vary per vector.
`timescale 1ns/1ps
module test_bf16_div_equiv;
    parameter integer N_RANDOM = 1000000;
    parameter integer FULL = 1;   // 0 = skip phases 1-2 (quick checks)
    reg clk = 0;
    always #5 clk = ~clk;

    reg  [15:0] opa = 0, opb = 0;
    reg  [1:0]  rmode = 0;
    wire [15:0] p_res;  wire p_inv, p_dbz, p_inx, p_ovf, p_unf;
    wire [15:0] c_res;  wire c_inv, c_dbz, c_inx, c_ovf, c_unf;

    bf16_div_pipeline dut (.clk(clk), .opa(opa), .opb(opb), .rmode(rmode),
        .result(p_res), .invalid(p_inv), .div_by_zero(p_dbz),
        .inexact(p_inx), .overflow(p_ovf), .underflow(p_unf));
    bf16_div_comb ref_comb (.opa(opa), .opb(opb), .rmode(rmode),
        .result(c_res), .invalid(c_inv), .div_by_zero(c_dbz),
        .inexact(c_inx), .overflow(c_ovf), .underflow(c_unf));

    // expected values travel through a 4-deep shift register with a valid bit
    reg [20:0] exp_pipe [0:3];
    reg [15:0] a_pipe [0:3], b_pipe [0:3];
    reg [1:0]  m_pipe [0:3];
    reg        v_pipe [0:3];
    reg        valid_in = 0;
    integer checked = 0, errors = 0, h;
    initial for (h = 0; h < 4; h = h + 1) v_pipe[h] = 0;

    always @(posedge clk) begin
        // compare the operation issued 4 edges ago (registered outputs settle after this edge)
        #1;
        if (v_pipe[3]) begin
            checked = checked + 1;
            if ({p_inv, p_dbz, p_inx, p_ovf, p_unf, p_res} !== exp_pipe[3]) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("MISMATCH a=%h b=%h rm=%0d  pipe=%b_%h  ref=%b_%h", a_pipe[3], b_pipe[3], m_pipe[3],
                             {p_inv, p_dbz, p_inx, p_ovf, p_unf}, p_res, exp_pipe[3][20:16], exp_pipe[3][15:0]);
            end
        end
    end
    // shift on the capture edge: the value present at this edge is what the DUT captured
    always @(posedge clk) begin
        for (h = 3; h > 0; h = h - 1) begin
            exp_pipe[h] <= exp_pipe[h-1]; a_pipe[h] <= a_pipe[h-1];
            b_pipe[h] <= b_pipe[h-1]; m_pipe[h] <= m_pipe[h-1]; v_pipe[h] <= v_pipe[h-1];
        end
        exp_pipe[0] <= {c_inv, c_dbz, c_inx, c_ovf, c_unf, c_res};
        a_pipe[0] <= opa; b_pipe[0] <= opb; m_pipe[0] <= rmode; v_pipe[0] <= valid_in;
    end

    task drive(input [15:0] a, input [15:0] b, input [1:0] m);
        begin
            @(negedge clk);
            opa = a; opb = b; rmode = m; valid_in = 1;
        end
    endtask

    integer ia, ib, xa, xb, n, seed;
    reg [7:0] E [0:6];
    initial begin
        E[0] = 8'd0; E[1] = 8'd1; E[2] = 8'd64; E[3] = 8'd127; E[4] = 8'd200; E[5] = 8'd254; E[6] = 8'd255;
        seed = 220;
        n = 0;
        // Phase 1: all significand pairs at boundary exponent pairs
        if (FULL) for (xa = 0; xa < 7; xa = xa + 1)
            for (xb = 0; xb < 7; xb = xb + 1)
                for (ia = 0; ia < 128; ia = ia + 1)
                    for (ib = 0; ib < 128; ib = ib + 1) begin
                        drive({n[0], E[xa], ia[6:0]}, {n[1], E[xb], ib[6:0]}, n[3:2]);
                        n = n + 1;
                    end
        $display("phase 1 issued (%0d)", n);
        // Phase 2: all exponent pairs, random significands, all rounding modes
        if (FULL) for (xa = 0; xa < 256; xa = xa + 1)
            for (xb = 0; xb < 256; xb = xb + 1) begin
                drive({n[0], xa[7:0], $random(seed)}, {n[1], xb[7:0], $random(seed)}, n[1:0] ^ n[3:2]);
                n = n + 1;
            end
        $display("phase 2 issued (%0d)", n);
        // Phase 3: fully random
        repeat (N_RANDOM) begin
            drive($random(seed), $random(seed), $random(seed));
            n = n + 1;
        end
        @(negedge clk); valid_in = 0;
        repeat (6) @(posedge clk);
        #2;
        $display("RESULT: %0d / %0d equivalent, %0d mismatches", checked - errors, checked, errors);
        if (errors != 0 || checked != n) $fatal(1, "BF16_DIV_EQUIV_FAILED (checked %0d of %0d)", checked, n);
        $display("BF16_DIV_EQUIV_PASSED");
        $finish;
    end
endmodule
