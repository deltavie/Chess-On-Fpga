# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\ezt\Downloads\ENSC-452\chess_game_workspace\chess_platform\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\ezt\Downloads\ENSC-452\chess_game_workspace\chess_platform\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {chess_platform}\
-hw {C:\Users\ezt\Downloads\ENSC-452\joystick_test\design_1_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {C:/Users/ezt/Downloads/ENSC-452/chess_game_workspace}

platform write
platform generate -domains 
platform active {chess_platform}
platform generate
platform active {chess_platform}
platform generate -domains standalone_domain,zynq_fsbl 
domain create -name {standalone_ps7_cortexa9_1} -display-name {standalone_ps7_cortexa9_1} -os {standalone} -proc {ps7_cortexa9_1} -runtime {cpp} -arch {32-bit} -support-app {empty_application}
platform generate -domains 
platform active {chess_platform}
domain active {zynq_fsbl}
domain active {standalone_domain}
domain active {standalone_ps7_cortexa9_1}
platform generate -quick
platform generate -domains standalone_ps7_cortexa9_1 
bsp reload
bsp config extra_compiler_flags "-mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -nostartfiles -g -Wall -Wextra -DUSE_AMP=1"
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains standalone_ps7_cortexa9_1 
platform active {chess_platform}
bsp reload
bsp config extra_compiler_flags "-mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -nostartfiles -g -Wall -Wextra -DUSE_AMP=1"
bsp write
bsp reload
bsp reload
platform generate -domains 
platform generate
platform clean
platform generate
platform clean
platform generate
platform generate
platform active {chess_platform}
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform clean
platform clean
platform active {chess_platform}
domain active {zynq_fsbl}
bsp reload
bsp config extra_compiler_flags "-mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -nostartfiles -g -Wall -Wextra"
bsp reload
domain active {standalone_ps7_cortexa9_1}
bsp reload
bsp config extra_compiler_flags "-mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -nostartfiles -g -Wall -Wextra -DUSE_AMP=1"
bsp reload
bsp reload
domain active {zynq_fsbl}
bsp reload
domain active {standalone_ps7_cortexa9_1}
bsp setlib -name xilffs -ver 4.4
bsp setlib -name xilpm -ver 3.2
bsp write
bsp reload
catch {bsp regenerate}
bsp write
bsp removelib -name xilpm
bsp removelib -name xilffs
bsp write
bsp reload
catch {bsp regenerate}
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform generate
platform active {chess_platform}
platform generate -domains 
platform clean
platform generate
platform active {chess_platform}
platform config -updatehw {C:/Users/ezt/Downloads/ENSC-452/joystick_test/design_1_wrapper.xsa}
platform generate
platform generate -domains standalone_domain,standalone_ps7_cortexa9_1,zynq_fsbl 
platform clean
platform generate
platform active {chess_platform}
platform generate -domains standalone_domain,standalone_ps7_cortexa9_1,zynq_fsbl 
domain active {standalone_domain}
domain active {standalone_ps7_cortexa9_1}
bsp reload
bsp reload
domain active {standalone_domain}
bsp config extra_compiler_flags "-mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -nostartfiles -g -Wall -Wextra"
bsp reload
domain active {standalone_ps7_cortexa9_1}
bsp config extra_compiler_flags "-mcpu=cortex-a9 -mfpu=vfpv3 -mfloat-abi=hard -nostartfiles -g -Wall -Wextra -DUSE_AMP=1"
bsp reload
