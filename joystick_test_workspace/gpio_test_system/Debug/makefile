#
# This file was created by Xilinx Vitis tool.
#


#
# tools
#

RM = rm -f
RMDIR = rm -rf



#
# variables
#

SDCARD_GEN = sdcard_gen
GENERATE_BIF = ::scw::generate_bif

XPFM_PATH = C:/Users/ezt/Downloads/ENSC-452/joystick_test_workspace/joystick_test_platform/export/joystick_test_platform/joystick_test_platform.xpfm
SYS_CONFIG = joystick_test_platform
DOMAINS = standalone_domain
BIF_PATH = C:/Users/ezt/Downloads/ENSC-452/joystick_test_workspace/gpio_test_system/Debug/system.bif

BITSTREAM_PATH = C:/Users/ezt/Downloads/ENSC-452/joystick_test_workspace/gpio_test/_ide/bitstream/design_1_wrapper.bit
SD_FILES = --elf C:/Users/ezt/Downloads/ENSC-452/joystick_test_workspace/gpio_test/Debug/gpio_test.elf,ps7_cortexa9_0

#
# primary build targets
#

all: package

package:
	-@echo Generating bif file for the system project
	generate_system_bif.bat 33064 ${XPFM_PATH} ${DOMAINS} ${BIF_PATH}
	${SDCARD_GEN} --xpfm ${XPFM_PATH} --sys_config ${SYS_CONFIG} --bif ${BIF_PATH} --bitstream ${BITSTREAM_PATH} ${SD_FILES}

clean:
	$(RMDIR) ./_sds
	${RMDIR} package
	${RM} system.bif

.PHONY: all package clean


