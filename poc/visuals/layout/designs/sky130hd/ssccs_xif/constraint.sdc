# SPDX-License-Identifier: CERN-OHL-P-2.0
# Copyright (c) 2026 Taeho Lee, SSCCS Initiative.
#
# See LICENSE-CERN-OHL-P-2.0.txt in this directory: the licence travels with a copy.
#
# XIF coprocessor, SkyWater 130 nm (sky130hd).
# 25 MHz, the carrier board's own crystal.

create_clock -period 40.0 -name clk [get_ports clk]
set_input_delay -clock clk 1.0 [all_inputs -no_clocks]
set_output_delay -clock clk 1.0 [all_outputs]
