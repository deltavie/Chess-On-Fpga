# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\ericD\Downloads\ENSC-452\chess_game_workspace\chess_platform\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\ericD\Downloads\ENSC-452\chess_game_workspace\chess_platform\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {chess_platform}\
-hw {C:\Users\ericD\Downloads\ENSC-452\joystick_test\design_1_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {C:/Users/ericD/Downloads/ENSC-452/chess_game_workspace}

platform write
platform generate -domains 
platform active {chess_platform}
platform generate
platform generate
platform generate -domains 
platform generate -domains standalone_domain,zynq_fsbl 
platform generate
platform clean
platform generate
