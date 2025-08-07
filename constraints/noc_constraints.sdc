create_clock -name clk -period 10 [get_ports clk]  ;# 100MHz for now
set_input_delay 2 -clock clk [all_inputs]
set_output_delay 2 -clock clk [all_outputs]