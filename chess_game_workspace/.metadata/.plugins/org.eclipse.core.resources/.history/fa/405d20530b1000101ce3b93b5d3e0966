#include "deltaTime.h"
#include "shared_ddr.h"
#include "xparameters.h"

long unsigned int *baseaddr_p = (uint32_t *)XPAR_DELTACOUNTER_0_S00_AXI_BASEADDR;
long unsigned int *dT = (long unsigned int*)DELTA_TIME_PTR;

void markDeltaTime()
{
	// Write to reg0 to write delta value to reg1.
	*(baseaddr_p+0) = 0x00000001;
	// Read reg1 for delta value.
	*dT = *(baseaddr_p+1)/(XPAR_AXI_TIMER_0_CLOCK_FREQ_HZ/1000);
	// Write to reg0 to reset delta value.
	*(baseaddr_p+0) = 0x00000000;
}
