################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (9-2020-q2-update)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Inc/GPIO-1.c \
../Inc/GPIO-2.c \
../Inc/GPIO-3.c \
../Inc/xungnhipclock.c \
../Inc/xungnhipclock2.c 

OBJS += \
./Inc/GPIO-1.o \
./Inc/GPIO-2.o \
./Inc/GPIO-3.o \
./Inc/xungnhipclock.o \
./Inc/xungnhipclock2.o 

C_DEPS += \
./Inc/GPIO-1.d \
./Inc/GPIO-2.d \
./Inc/GPIO-3.d \
./Inc/xungnhipclock.d \
./Inc/xungnhipclock2.d 


# Each subdirectory must supply rules for building sources it contributes
Inc/%.o: ../Inc/%.c Inc/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DNUCLEO_F401RE -DSTM32 -DSTM32F401RETx -DSTM32F4 -c -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/button" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Include" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/buzzer" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/led" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/sensor" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/serial" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/ucglib" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Utilities" -I"G:/STM32/DAY4/Inc" -I"G:/THCS C/TAI LIEU/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/STM32F401RE_StdPeriph_Driver/inc" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

