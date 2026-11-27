#dc_shell t f sv_comp.tcl

set ::env(IO_SYNC) 1

set wb_clk_i wb_clk_i

set sync_fifo           sync_fifo
set cnt_cose            cnt_cose
set cnt_fine            cnt_fine
set cnt_top             cnt_top
set coarse_4bit         coarse_4bit
set d_ff                d_ff
set dly_1ns             dly_1ns
set dly_dff_init        dly_dff_init
set fsm_decoder         fsm_decoder
set integrated_pwm      integrated_pwm
set X1_pkg              X1_pkg
set Wb_slave            Wb_slave
set ScanDebug           ScanDebug
set direct_command_if   direct_command_if
set top_module          top_module
set my_toplevel         top_module_wr

#/users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/src/
# Define search paths for libraries and source files
set search_path ".   /apps/eda/synopsys/syn/U-2022.03-SP3/libraries/syn\
                     /apps/eda/synopsys/syn/U-2022.03-SP3/minpower\
                     /apps/eda/synopsys/syn/U-2022.03-SP3/dw/syn_ver\
                     /apps/eda/synopsys/syn/U-2022.03-SP3/dw/sim_ver\
                     /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/src/
                     /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/syn/
                     /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/script/
                     /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/libs/
                  "

set target_library "scs130hd_tt_1.80v_25C.db"
set link_library "* dw_foundation.sldb scs130hd_tt_1.80v_25C.db"
set synthetic_library "dw_foundation.sldb"


analyze -format sverilog /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/src/X1_pkg.sv

# Analyze Verilog and SystemVerilog source files
 analyze -library WORK -format sverilog {
     ../src/cnt_cose.sv
     ../src/cnt_fine.sv
     ../src/cnt_top.sv
     ../src/d_ff.sv
     ../src/dly_1ns.sv
     ../src/dly_dff_init.sv
     ../src/direct_command_if.sv
     ../src/fsm_decoder.sv
     ../src/Wb_slave.sv
     ../src/sync_fifo.sv
     ../src/top_module.sv
     ../src/top_module_wr.sv
 }

analyze -format verilog /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/src/coarse_4bit.v
analyze -format verilog /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/src/integrated_pwm.v
analyze -format verilog /users/staff/elesamj/skywater_digital/TAPEOUT_DECEMBER_2026/frt_end/src/ScanDebug.v
 
  
#=================================
#  dly_1ns subblock _elaborate
#=================================
elaborate  $dly_1ns
current_design $dly_1ns
insert_buffer i_inp scs130hd_dlygate4sd2_1  -new_net_names w_out_* -new_cell_names fine_buf -no_of_cells 5
set_dont_touch [get_cell fine_buf*]
report_cell [get_cell fine_buf*]
set_dont_touch [get_net i_inp]
set_dont_touch [get_net w_out_*]
set_dont_touch $dly_1ns
link
uniquify
compile -map_effort high

#=================================
# d flop subblock _elaborate
#=================================
elaborate  $d_ff
current_design $d_ff
# Adding buffers at output of flops to avoid loading
insert_buffer i_clk scs130hd_buf_16  -new_net_names i_clk_buf -new_cell_names i_clk_wb -no_of_cells 1
insert_buffer o_q scs130hd_clkbuf_4 -new_net_names w_out -new_cell_names d_ff_buf -no_of_cells 1
set_dont_touch $d_ff
report_cell [get_cell d_ff*]
link
uniquify
compile -map_effort high

#=================================
#  dly_dff_init subblock _elaborate
#=================================
elaborate  $dly_dff_init
current_design $dly_dff_init
dont_touch $dly_dff_init
dont_touch dly_1ns_inst_*
report_cell [get_cell dly_1ns_inst_*]
set_dont_touch dly_1ns_inst_*
link
uniquify
compile -map_effort high

#=================================
#  cnt_fine subblock _elaborate
#=================================
elaborate  $cnt_fine
current_design $cnt_fine
dont_touch $cnt_fine
link
uniquify
compile -map_effort high

#=================================
# cnt_cose subblock _elaborate
#=================================
elaborate  $cnt_cose
current_design $cnt_cose
insert_buffer i_sys_rst  scs130hd_buf_16  -new_net_names i_sys_rst_buf  -new_cell_names i_sys_rst_usr -no_of_cells 1
dont_touch $cnt_cose
#set_dont_touch [get_net i_sys_rst ]
#set_dont_touch [get_net i_sys_rst_buf ]
#set_dont_touch [get_cell i_sys_rst_usr ]
link
uniquify
compile -map_effort high

#=================================
#  cnt_top subblock_elaborate
#=================================
elaborate  $cnt_top
current_design $cnt_top
#dont_touch $cnt_top
link
uniquify
compile -map_effort high

#=================================
#  fsm_decoder subblock _elaborate
#=================================
 elaborate  $fsm_decoder
 current_design $fsm_decoder
 link
 uniquify
 compile -map_effort high
 
#=================================
# async_fifo_1 subblock_elaborate
#=================================
elaborate  $sync_fifo
current_design $sync_fifo
link
uniquify
compile -map_effort high 

#=================================
#  Wb_slave subblock_elaborate
#=================================
elaborate  $Wb_slave
current_design $Wb_slave
#dont_touch $Wb_slave
link
uniquify
compile -map_effort high
 
#=================================
#  ScanDebug subblock_elaborate
#=================================
elaborate  $ScanDebug
current_design $ScanDebug
link
uniquify
compile -map_effort high

#=================================
#  top_module subblock_elaborate
#=================================
elaborate  $top_module
current_design $top_module
link
uniquify
compile -map_effort high

#=================================
#  coarse_4bit subblock_elaborate
#=================================
elaborate  $coarse_4bit
current_design $coarse_4bit
#dont_touch $coarse_4bit
link
uniquify
compile -map_effort high

#=================================
#  integrated_pwm subblock_elaborate
#=================================
elaborate  $integrated_pwm
current_design $integrated_pwm
link
uniquify
compile -map_effort high

#=================================
#  subblock _elaborate  , scs130hd_clkbuf_16
#================================= 
# Creating the system clock
elaborate  $my_toplevel
current_design $my_toplevel
 
 # current_design $my_toplevel

link
uniquify
ungroup -flatten -all
check_design
# compile_ultra
check_timing

create_clock [get_ports $wb_clk_i] -name wb_clk_i -period 100.0
puts "\[INFO\]: Creating clock {wb_clk_i} for port $wb_clk_i with period: 100.0 ns"
insert_buffer wb_clk_i scs130hd_clkbuf_16  -new_net_names i_wb_clk_buf -new_cell_names clk_buf_wb -no_of_cells 1

# Verify buffer insertion
report_net -connections [get_ports {wb_clk_i  }]
report_net -connections [get_nets {i_wb_clk_buf   }]
# verifying the buffer insertions clk_buf_wb clk_buf_user clk_buf_1 clk_buf_2
report_cell clk_buf_wb
#report_cell clk_buf_user

 link
 uniquify
 compile -map_effort high
 
# Set Verilog output configurations
set sverilogout_no_tri true
set sverilogout_unconnected_prefix "UNCONNECTED"
set sverilogout_single_bit false
set edifout_netlist_only true
set DRIVINGCELL inv_1
set DRIVE_PIN {Y}

# Clock non-idealities for wb_clk_i
set_clock_uncertainty 0.25 [get_clocks wb_clk_i]
set_clock_uncertainty 0.25 [get_clocks wb_clk_i]
puts "\[INFO\]: Setting clock uncertainty to: 0.25 ns for wb_clk_i"

set_clock_transition 0.15 [get_clocks wb_clk_i]
set_clock_transition 0.15 [get_clocks wb_clk_i]
puts "\[INFO\]: Setting clock transition to: 0.15 ns for wb_clk_i"

# Maximum transition time for the design nets
set_max_transition 0.9 [current_design]
puts "\[INFO\]: Setting maximum transition to: 0.5 ns"

# Maximum fanout
set_max_fanout 7 [current_design]
puts "\[INFO\]: Setting maximum fanout to: 5"

# Timing paths delays derate
set_timing_derate -early 0.95
set_timing_derate -late 1.05
puts "\[INFO\]: Setting timing derate to: 5%"

# Reset input delay for i_s00_axis_aresetn (100 MHz clock)
set_input_delay [expr 10.0 * 0.5] -clock [get_clocks wb_clk_i] [get_ports wb_rst_i]

#set_false_path -from [get_ports wb_rst_i] -to [all_registers -data_pins]
#set_false_path -from [get_ports user_rst] -to [all_registers -data_pins]

# Multicycle paths
set_multicycle_path -setup 2 -through [get_ports {wbs_ack_o}]
set_multicycle_path -hold 1  -through [get_ports {wbs_ack_o}]
set_multicycle_path -setup 2 -through [get_ports {wbs_cyc_i}]
set_multicycle_path -hold 1  -through [get_ports {wbs_cyc_i}]
set_multicycle_path -setup 2 -through [get_ports {wbs_stb_i}]
set_multicycle_path -hold 1  -through [get_ports {wbs_stb_i}]

# Define latencies for the 100MHZ clock
set i_wb_clk_max_latency 4.57
set i_wb_clk_min_latency 4.11
set_clock_latency -source -max $i_wb_clk_max_latency [get_clocks {wb_clk_i}]
set_clock_latency -source -min $i_wb_clk_min_latency [get_clocks {wb_clk_i}]
set_clock_latency -source -max $i_wb_clk_max_latency [get_clocks {wb_clk_i}]
set_clock_latency -source -min $i_wb_clk_min_latency [get_clocks {wb_clk_i}]
puts "\[INFO\]: Setting clock latency range: $i_wb_clk_min_latency : $i_wb_clk_max_latency"

# Define transition times for the clock
set usr_i_wb_clk_tran 0.13 ; # Example transition time for 10 MHz clock
set_input_transition $usr_i_wb_clk_tran [get_ports {wb_clk_i}]
set_input_transition $usr_i_wb_clk_tran [get_ports {wb_clk_i}]
puts "\[INFO\]: Setting clock transition for 100 MHz: $usr_i_wb_clk_tran"

 # Input delays
# set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {mprj_io_10}]
# set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {la_data_in[*]}]
#set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {i_tdc_cnt[*]}]
#set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {i_tdc_vld}]
# set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {mprj_io_36}]
# set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {mprj_io_11}]
set_input_delay -max 3.74 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_we_i}]
set_input_delay -max 3.89 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_adr_i[*]}]
set_input_delay -max 4.13 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_stb_i}]
set_input_delay -max 4.61 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_dat_i[*]}]
set_input_delay -max 4.74 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_cyc_i}]
set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] [get_ports {stop_bit_i[*]}]
set_input_delay -max 3.17 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_sel_i[*]}]
# set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {mprj_io_10}]
# set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {la_data_in[*]}]
#set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {i_tdc_cnt[*]}]
#set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {i_tdc_vld}]
# set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {mprj_io_36}]
# set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {mprj_io_11}]
set_input_delay -min 0.79 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_adr_i[*]}]
set_input_delay -min 1.04 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_dat_i[*]}]
set_input_delay -min 1.65 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_we_i}]
set_input_delay -min 1.69 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_cyc_i}]
set_input_delay -min 1.86 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_stb_i}] 
set_input_delay -min 1.19 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_sel_i[*]}] 
set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] [get_ports {stop_bit_i[*]}]

if { $::env(IO_SYNC) } {
	set in_ext_delay 4
	puts "\[INFO\]: Setting input ports external delay to: $in_ext_delay"
	set_input_delay -max [expr $in_ext_delay + 4.55] -clock [get_clocks {wb_clk_i}] [get_ports {ScanInDL}]
	set_input_delay -min [expr $in_ext_delay + 1.26] -clock [get_clocks {wb_clk_i}] [get_ports {ScanInDL}]
  set_input_delay -max [expr $in_ext_delay + 4.55] -clock [get_clocks {wb_clk_i}] [get_ports {ScanInDR}]
	set_input_delay -min [expr $in_ext_delay + 1.26] -clock [get_clocks {wb_clk_i}] [get_ports {ScanInDR}]
  set_input_delay -max [expr $in_ext_delay + 4.55] -clock [get_clocks {wb_clk_i}] [get_ports {TM}]
	set_input_delay -min [expr $in_ext_delay + 1.26] -clock [get_clocks {wb_clk_i}] [get_ports {TM}]
  set_input_delay -max [expr $in_ext_delay + 4.55] -clock [get_clocks {wb_clk_i}] [get_ports {ScanInCC}]
	set_input_delay -min [expr $in_ext_delay + 1.26] -clock [get_clocks {wb_clk_i}] [get_ports {ScanInCC}]
}

# Input Transition
set_input_transition -max 0.14  [get_ports {wbs_we_i}]
set_input_transition -max 0.18  [get_ports {wbs_sel_i[*]}]
set_input_transition -max 0.15  [get_ports {wbs_stb_i}]
set_input_transition -max 0.17  [get_ports {wbs_cyc_i}]
set_input_transition -max 0.84  [get_ports {wbs_dat_i[*]}]
set_input_transition -max 0.50  [get_ports {stop_bit_i[*]}]
set_input_transition -max 0.38  [get_ports {ScanInDL}]
set_input_transition -max 0.38  [get_ports {ScanInDR}]
set_input_transition -max 0.38  [get_ports {TM}]
#input transitio for la_data_in was changed from 0.86 to 0.5 on 09/07/2025
# set_input_transition -max 0.50  [get_ports {la_data_in[*]}]
#set_input_transition -max 0.50  [get_ports {i_tdc_cnt[*]}]
#set_input_transition -max 0.50  [get_ports {i_tdc_vld}]
# set_input_transition -max 0.38  [get_ports {mprj_io_10}]
# set_input_transition -max 0.38  [get_ports {mprj_io_11}]
set_input_transition -max 0.92  [get_ports {wbs_adr_i[*]}]
# set_input_transition -min 0.05  [get_ports {mprj_io_10}]
# set_input_transition -min 0.05  [get_ports {mprj_io_11}]
# set_input_transition -min 0.07  [get_ports {la_data_in[*]}]
#set_input_transition -min 0.07  [get_ports {i_tdc_cnt[*]}]
#set_input_transition -min 0.07  [get_ports {i_tdc_vld}]
set_input_transition -min 0.07  [get_ports {wbs_adr_i[*]}]
set_input_transition -min 0.07  [get_ports {wbs_dat_i[*]}]
set_input_transition -min 0.09  [get_ports {wbs_cyc_i}]
set_input_transition -min 0.09  [get_ports {wbs_we_i}]
set_input_transition -min 0.09  [get_ports {wbs_sel_i}]
set_input_transition -min 0.15  [get_ports {wbs_stb_i}]
set_input_transition -min 0.07  [get_ports {stop_bit_i[*]}]
set_input_transition -min 0.05  [get_ports {ScanInDL}]
set_input_transition -min 0.05  [get_ports {ScanInDR}]
set_input_transition -min 0.05  [get_ports {TM}]


# Output delays
# set_output_delay -max 1.0 -clock [get_clocks {wb_clk_i}] [get_ports {la_data_out[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {sl_float_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {sl_addr_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {sl_data_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {bl_addr_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {bl_data_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {bl_float_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {wl_float_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {wl_addr_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {wl_data_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {pwm_pulse_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {mux_sel_o[*]}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {v_count_o}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {precharge_o}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {hold_o}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {start_o}]
set_output_delay -min 0 -clock  [get_clocks {wb_clk_i}] [get_ports {ramp_o}]



set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {sl_float_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {sl_addr_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {sl_data_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {bl_addr_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {bl_data_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {bl_float_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {wl_float_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {wl_addr_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {wl_data_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {pwm_pulse_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {mux_sel_o[*]}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {v_count_o}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {precharge_o}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {hold_o}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {ramp_o}]
set_output_delay -max 1.0 -clock  [get_clocks {wb_clk_i}] [get_ports {start_o}]

set_output_delay -max 3.62 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_dat_o[*]}]
set_output_delay -min 1.13 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_dat_o[*]}]
set_output_delay -min 1.37 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_ack_o}]
set_output_delay -max 8.41 -clock [get_clocks {wb_clk_i}] [get_ports {wbs_ack_o}]


if { $::env(IO_SYNC) } {
	set out_ext_delay 4
	puts "\[INFO\]: Setting output ports external delay to: $out_ext_delay"
	 set_output_delay -max [expr $out_ext_delay + 9.12] -clock [get_clocks {wb_clk_i}] [get_ports {TM_o}]
	 set_output_delay -min [expr $out_ext_delay + 3.9]  -clock [get_clocks {wb_clk_i}] [get_ports {TM_o}]
   set_output_delay -max [expr $out_ext_delay + 9.12] -clock [get_clocks {wb_clk_i}] [get_ports {ScanOutCC}]
	 set_output_delay -min [expr $out_ext_delay + 3.9]  -clock [get_clocks {wb_clk_i}] [get_ports {ScanOutCC}]
}


# Direct interface inputs use the standard LA data-in timing.
set direct_mode_inputs [get_ports {
    interface_sel
    i_Levelsh_enable
    i_cmd_valid
    i_mode[*]
    i_row_index[*]
    i_col_index[*]
    i_pwm_data[*]
    i_compute_last
    i_compute_all_columns
    i_target_set1[*]
    i_target_set2[*]
    i_target_reset1[*]
    i_target_reset2[*]
    i_no_of_clk_cycles[*]
    i_counter_value[*]
    i_tdc_time_out[*]
    i_tdc_dead_time[*]
    i_result_ready
}]

set_input_delay -max 1.87 -clock [get_clocks {wb_clk_i}] $direct_mode_inputs
set_input_delay -min 0.18 -clock [get_clocks {wb_clk_i}] $direct_mode_inputs
set_input_transition -max 0.86 $direct_mode_inputs
set_input_transition -min 0.07 $direct_mode_inputs

# Direct interface and read isolation outputs use the LA data-out timing.
set direct_mode_outputs [get_ports {
    o_levelsh_enable
    o_cmd_ready
    o_busy
    o_command_accepted
    o_compute_pending
    o_error[*]
    o_error_valid
    o_operation_done
    o_program_readback_active
    o_result_valid
    o_result_data[*]
    o_result_last
    read_iso_d
    read_iso_bar_d
}]

set_output_delay -max 1.0 -clock [get_clocks {wb_clk_i}] $direct_mode_outputs
set_output_delay -min 0.0 -clock [get_clocks {wb_clk_i}] $direct_mode_outputs


# if {[llength [get_clocks wb_rst_i]]} { remove_clock wb_rst_i }
# if {[llength [get_clocks user_rst]]} { remove_clock user_rst }
# Output loads
set_load 0.19 [all_outputs]

# Linking, uniquifying, and final checks
link
uniquify
ungroup -flatten -all
check_design
check_timing
compile_ultra
# ompile_ultra -incremental -only_design_rule
check_timing

# Reporting
report_area
report_timing
report_power
report_cell

# Netlist and SDF file generation
cd netlist
set filename [format "%s%s"  $my_toplevel ".ddc"]
write -format ddc -hierarchy -output $filename

set filename [format "%s%s"  $my_toplevel ".sdf"]
write_sdf -version 1.0 $filename

set filename [format "%s%s"  $my_toplevel ".syn.v"]
write -format verilog -hierarchy -output $filename
                                                 
set filename [format "%s%s"  $my_toplevel ".sdc"]
write_sdc $filename                                                        

# Reporting files generation
cd ../rpts
redirect [format "%s%s" $my_toplevel  _design.repC] { report_design }
redirect [format "%s%s" $my_toplevel  _area.repC] { report_area }
redirect -append [format "%s%s" $my_toplevel  _area.repC] { report_reference }
redirect [format "%s%s" $my_toplevel  _latches.repC] { report_register -level_sensitive }
redirect [format "%s%s" $my_toplevel  _flops.repC] { report_register -edge }
redirect [format "%s%s" $my_toplevel  _violators.repC] { report_constraint -all_violators }
redirect [format "%s%s" $my_toplevel  _power.repC] { report_power }
redirect [format "%s%s" $my_toplevel  _max_timing.repC] { report_timing -delay max -nworst 3 -max_paths 20 -greater_path 0 -path full -nosplit}
redirect [format "%s%s" $my_toplevel  _min_timing.repC] { report_timing -delay min -nworst 3 -max_paths 20 -greater_path 0 -path full -nosplit}
redirect [format "%s%s" $my_toplevel  _out_min_timing.repC] { report_timing -to [all_outputs] -delay min -nworst 3 -max_paths 1000000 -greater_path 0 -path full -nosplit}


report_constraints -all_violators


#top_uut/tdc_cnt_top_inst/tdc_cntrs[0].cnt_fine_inst/n536
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[0].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_0 -new_cell_names buf_n536_0 -no_of_cells 1
set_dont_touch [get_cells buf_n536_0]      
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[1].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_1 -new_cell_names buf_n536_1 -no_of_cells 1
set_dont_touch [get_cells buf_n536_1]             
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[2].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_2 -new_cell_names buf_n536_2 -no_of_cells 1
set_dont_touch [get_cells buf_n536_2]              
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[3].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_3 -new_cell_names buf_n536_3 -no_of_cells 1
set_dont_touch [get_cells buf_n536_3]
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[4].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_4 -new_cell_names buf_n536_4 -no_of_cells 1
set_dont_touch [get_cells buf_n536_4]
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[5].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_5 -new_cell_names buf_n536_5 -no_of_cells 1
set_dont_touch [get_cells buf_n536_5]  
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[6].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_6 -new_cell_names buf_n536_6 -no_of_cells 1
set_dont_touch [get_cells buf_n536_6]    
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[7].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_7 -new_cell_names buf_n536_7 -no_of_cells 1
set_dont_touch [get_cells buf_n536_7]       
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[8].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_8 -new_cell_names buf_n536_8 -no_of_cells 1
set_dont_touch [get_cells buf_n536_8] 
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[9].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_9 -new_cell_names buf_n536_9 -no_of_cells 1
set_dont_touch [get_cells buf_n536_9]  
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[10].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_10 -new_cell_names buf_n536_10 -no_of_cells 1
set_dont_touch [get_cells buf_n536_10]     
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[11].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_11 -new_cell_names buf_n536_11 -no_of_cells 1
set_dont_touch [get_cells buf_n536_11]      
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[12].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_12 -new_cell_names buf_n536_12 -no_of_cells 1
set_dont_touch [get_cells buf_n536_12] 
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[13].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_13 -new_cell_names buf_n536_13 -no_of_cells 1
set_dont_touch [get_cells buf_n536_13]  
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[14].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_14 -new_cell_names buf_n536_14 -no_of_cells 1
set_dont_touch [get_cells buf_n536_14] 
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[15].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_15 -new_cell_names buf_n536_15 -no_of_cells 1
set_dont_touch [get_cells buf_n536_15]    
insert_buffer [get_nets top_uut/tdc_cnt_top_inst/tdc_cntrs[16].cnt_fine_inst/n536] scs130hd_buf_8 -new_net_names n536_buf_net_16 -new_cell_names buf_n536_16 -no_of_cells 1
set_dont_touch [get_cells buf_n536_16]       



# ---------------- DFT SPEC (drives SPF) ----------------                  
# # remove any accidental clocks on resets
# if {[sizeof_collection [get_clocks {wb_rst_i user_rst}]]}
 # {
  # remove_clock [get_clocks {wb_rst_i user_rst}]
# }

# # Define DFT pins in SPEC view (NOT existing_dft)
# set_dft_signal -view spec -type ScanClock -port {wb_clk_i wb_clk_i} -timing {40 60}
# set_dft_signal -view spec -type Reset     -port wb_rst_i -active_state 0
# set_dft_signal -view spec -type Reset     -port user_rst -active_state 0
# set_dft_signal -view spec -type TestMode   -port la_data_in[35] -active_state 1
# set_dft_signal -view spec -type ScanEnable -port la_data_in[32]
# set_dft_signal -view spec -type ScanDataIn  -port la_data_in[33]
# set_dft_signal -view spec -type ScanDataOut -port la_data_out[123]

# # Single scan chain
# set_scan_path chain1 -view spec -scan_data_in la_data_in[33] -scan_data_out la_data_out[123]
# set_scan_configuration -chain_count 1

# # Create protocol from SPEC and write SPF
# create_test_protocol
# report_dft_signal -view spec
# write_test_protocol -output rpts/scan_inserted.spf

# # Then proceed
# dft_drc
# preview_dft
# insert_dft
# write_file -format verilog -hierarchy -output rpts/scan_inserted.v
# report_scan_path -chain all -output rpts/scan_chain.rpt
# report_scan_path -cell  all -output rpts/scan_cells.rpt

# set transition_repair_report_dir [file normalize [file join [pwd] rpts_transition_repair]]