#include "stm32f401re.h"
#include "xungnhipclock.h"

int main(void)
{
    SystemInit();

    XungNhipClock_Init();

    while (1);
}
