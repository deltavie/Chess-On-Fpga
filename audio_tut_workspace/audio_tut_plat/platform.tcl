# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\ericD\Xilinx\ENSC-452\audio_tut_workspace\audio_tut_plat\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\ericD\Xilinx\ENSC-452\audio_tut_workspace\audio_tut_plat\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {audio_tut_plat}\
-hw {C:\Users\ericD\Xilinx\ENSC-452\project_1\design_1_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {C:/Users/ericD/Xilinx/ENSC-452/audio_tut_workspace}

platform write
platform generate -domains 
platform active {audio_tut_plat}
platform generate
domain active {zynq_fsbl}
bsp reload
bsp reload
platform generate -domains 
