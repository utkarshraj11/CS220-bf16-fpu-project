# *** BF16 ADDSUB SYNTHESIS ***

set RTL_DIR "[pwd]/verilog"
set REPORT_DIR "[pwd]/synthesis/addsub_baseline_reports"

file mkdir $REPORT_DIR
file mkdir "$REPORT_DIR/work"

define_design_lib WORK -path "$REPORT_DIR/work"

# technology library
set LIB "/usr/local/synopsys/pdk/SAED32_EDK/lib/stdcell_rvt/db_nldm/saed32rvt_ss0p7v125c.db"

set_app_var target_library [list $LIB]
set_app_var link_library [list "*" $LIB]

# load our native BF16 AddSub implementation
analyze -format verilog "$RTL_DIR/bf16_addsub_native.v"

elaborate bf16_addsub_pipeline
current_design bf16_addsub_pipeline
link

check_design > "$REPORT_DIR/check_design.log"

# clock and input/output constraints
create_clock -name clk -period 2.0 -waveform {0 1} [get_ports clk]

set DATA_INPUTS [remove_from_collection [all_inputs] [get_ports clk]]

set_input_delay 0.1 -max -clock clk $DATA_INPUTS
set_output_delay 0.1 -max -clock clk [all_outputs]

set_clock_uncertainty 0.2 -setup [get_clocks clk]
set_clock_uncertainty 0.2 -hold [get_clocks clk]

# synthesize our AddSub implementation
compile_ultra

# generate our synthesis reports
report_qor > "$REPORT_DIR/qor_report.log"
report_area -hierarchy > "$REPORT_DIR/area_report.log"
report_timing -max_paths 20 > "$REPORT_DIR/timing_report.log"
report_power -hierarchy > "$REPORT_DIR/power_report.log"
report_reference -hierarchy > "$REPORT_DIR/reference_report.log"

# save our synthesized netlist and constraints
write -format verilog -hierarchy -output "$REPORT_DIR/mapped.v"
write_sdc "$REPORT_DIR/constraints.sdc"

puts "BF16 ADDSUB BASELINE SYNTHESIS COMPLETE"
puts "Reports: $REPORT_DIR"

exit
