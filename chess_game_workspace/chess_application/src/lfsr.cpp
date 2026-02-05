#include "lfsr.h"
#include "xparameters.h"

int lfsrGetValue() {
	int *baseaddr_p = (int *)XPAR_LFSR_0_S00_AXI_BASEADDR;
	return *baseaddr_p;

}


