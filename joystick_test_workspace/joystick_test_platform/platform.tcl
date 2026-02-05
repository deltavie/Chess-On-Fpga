# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\ericD\Xilinx\ENSC-452\joystick_test_workspace\joystick_test_platform\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\ericD\Xilinx\ENSC-452\joystick_test_workspace\joystick_test_platform\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {joystick_test_platform}\
-hw {C:\Users\ericD\Xilinx\ENSC-452\joystick_test\design_1_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {C:/Users/ericD/Xilinx/ENSC-452/joystick_test_workspace}

platform write
platform generate -domains 
platform active {joystick_test_platform}
platform generate
platform generate -domains standalone_domain,zynq_fsbl 
platform active {joystick_test_platform}
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform generate -domains 
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform generate -domains 
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform generate -domains 
platform generate -domains standalone_domain,zynq_fsbl 
platform clean
platform generate
