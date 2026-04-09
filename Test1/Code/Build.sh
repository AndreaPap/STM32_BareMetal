arm-none-eabi-as Firmware.s -o Firmware.o
arm-none-eabi-ld -T Linker.ld Firmware.o -o Firmware.elf
arm-none-eabi-objdump -h Firmware.o
arm-none-eabi-objdump -h Firmware.elf
# openocd -f interface/stlink.cfg -f target/stm32f4x.cfg -c "program Firmware.elf verify reset exit"
