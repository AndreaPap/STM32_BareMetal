/*
Per la prima dimensione vedere la vector table, per sicurezza ho aggiunto un margine e portato
a 512 bytes, se fai conto preciso considera che ognuna word a 4 byte quindi a ultimo indirizzo + 4.
Per le altre dimensioni vedi datasheet su memory mapping, ricorda che KB = numero * 1024 in decimale
*/

MEMORY
{
	/* STM32F411
   	FLASH_VECT (rx) : ORIGIN = 0x08000000      , LENGTH = 512  					
   	FLASH_CODE (rx) : ORIGIN = 0x08000000 + 512, LENGTH = 512K - 512
   	SRAM(rwx)       : ORIGIN = 0x20000000      , LENGTH = 128K
   	*/
   	
   	/*STM32F401RCT6*/
   	FLASH (rx) 		: ORIGIN = 0x08000000      , LENGTH = 265K  					
   	SRAM(rwx)       : ORIGIN = 0x20000000      , LENGTH = 64K
} 

StackAddress = ORIGIN(SRAM) + LENGTH(SRAM);

SECTIONS
{
	VectorTable : 
	{ 
		KEEP(*(.VectorTable)) 
	} > FLASH

}


