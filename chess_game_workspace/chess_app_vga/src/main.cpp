// Libraries.
#include <stdio.h>
#include "xil_cache.h"
#include "xil_printf.h"
#include <stdio.h>
#include <stdlib.h>
#include <list>
#include <cstdlib>
#include <unistd.h>

// Project files.
#include "vga.h"
#include "timer_interrupt.h"
#include "shared_ddr.h"

// Vga sync flags.
bool *GAME_TIMER_INTR_FLG = (bool*) GAME_TIMER_INTR_FLG_PTR;
/*
 * Main function.
 */
int main()
{
	// Initialize.
	while(1){
		if(*GAME_TIMER_INTR_FLG == true){
			VGA_AvailableBufferToDisplay();
		}
	}
	// Cleanup.
	return 0;
}
