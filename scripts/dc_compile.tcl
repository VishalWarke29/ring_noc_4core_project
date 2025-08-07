# DC compile script

# Read design
read_verilog ../rtl/packet.vh
read_verilog ../rtl/router.v
read_verilog ../rtl/core_stub.v
read_verilog ../rtl/noc_top.v

# Read constraints
read_sdc ../constraints/noc_constraints.sdc

# Set design
current_design noc_top
link

# Compile
compile_ultra

# Output
write -format ddc -hierarchy -output ../synth/noc_top.ddc
write_sdf ../synth/noc_top.sdf
write_verilog -output ../synth/noc_top_synth.v
report_area > ../reports/area.rpt
report_power > ../reports/power.rpt
report_timing > ../reports/timing.rpt