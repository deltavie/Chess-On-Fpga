#include "sleep_compatible.h"
#include "sleep.h"

namespace bsp_sleep
{
	void usleep(unsigned long useconds)
	{
		::usleep(useconds);
	}
	void sleep(unsigned int seconds)
	{
		::sleep(seconds);
	}
}
