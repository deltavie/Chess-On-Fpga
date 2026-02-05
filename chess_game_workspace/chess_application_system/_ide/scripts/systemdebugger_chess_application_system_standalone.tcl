# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\ezt\Downloads\ENSC-452\chess_game_workspace\chess_application_system\_ide\scripts\systemdebugger_chess_application_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\ezt\Downloads\ENSC-452\chess_game_workspace\chess_application_system\_ide\scripts\systemdebugger_chess_application_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zed 210248469128" && level==0 && jtag_device_ctx=="jsn-Zed-210248469128-03727093-0"}
fpga -file C:/Users/ezt/Downloads/ENSC-452/chess_game_workspace/chess_application/_ide/bitstream/design_1_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/ezt/Downloads/ENSC-452/chess_game_workspace/chess_platform/export/chess_platform/hw/design_1_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/ezt/Downloads/ENSC-452/chess_game_workspace/chess_application/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/ezt/Downloads/ENSC-452/chess_game_workspace/chess_application/Debug/chess_application.elf
targets -set -nocase -filter {name =~ "*A9*#1"}
dow C:/Users/ezt/Downloads/ENSC-452/chess_game_workspace/chess_app_vga/Debug/chess_app_vga.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
targets -set -nocase -filter {name =~ "*A9*#1"}
con
