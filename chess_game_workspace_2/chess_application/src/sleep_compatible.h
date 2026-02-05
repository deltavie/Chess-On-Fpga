#ifndef sleep_compatible_h
#define sleep_compatible_h

namespace bsp_sleep
{
void usleep(unsigned long useconds);
void sleep(unsigned int seconds);
}

#endif
