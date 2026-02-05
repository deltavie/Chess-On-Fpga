#include <stdio.h>
#include "xil_types.h"
#include "xtmrctr.h"
#include "xparameters.h"

#include "xil_io.h"
#include "xil_exception.h"
#include "xscugic.h"
#include <stdlib.h>
#include <stdbool.h>

#ifndef timer_interrupt_h
#define timer_interrupt_h

// Functions.
void Timer_Interrupt_Initialize(XTmrCtr* TimerInstancePtr, uint Reload, XTmrCtr_Handler Handler);
void Timer_Interrupt_Start(XTmrCtr* TimerInstancePtr, uint Reload);

#endif
