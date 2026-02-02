#include "xungnhipclock.h"
#include "stm32f401re.h"

#define RCC_BASE_ADDR        0x40023800UL
#define RCC_CFGR_OFFSET     0x08UL
#define GPIOA_BASE_ADDR     0x40020000UL

void XungNhipClock_Init(void)
{
    uint32_t *pRccCfgrReg = (uint32_t *)(RCC_BASE_ADDR + RCC_CFGR_OFFSET);

    /* Configure MCO1 */
    *pRccCfgrReg &= ~(0x3 << 21);
    *pRccCfgrReg |= (1 << 25);
    *pRccCfgrReg |= (1 << 26);

    /* Enable GPIOA clock */
    uint32_t *pRccAhb1Enr = (uint32_t *)(RCC_BASE_ADDR + 0x30);
    *pRccAhb1Enr |= (1 << 0);

    /* PA8 alternate function */
    uint32_t *pGPIOAModeReg = (uint32_t *)(GPIOA_BASE_ADDR + 0x00);
    *pGPIOAModeReg &= ~(0x3 << 16);
    *pGPIOAModeReg |=  (0x2 << 16);

    /* AFRH for PA8 */
    uint32_t *pGPIOAAltFunHighReg = (uint32_t *)(GPIOA_BASE_ADDR + 0x24);
    *pGPIOAAltFunHighReg &= ~(0xF << 0);
}
