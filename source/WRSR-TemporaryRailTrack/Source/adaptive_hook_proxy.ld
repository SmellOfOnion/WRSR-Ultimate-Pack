OUTPUT_FORMAT(elf64-x86-64)

SECTIONS
{
  . = 0x17000;
  .text :
  {
    *(.text*)
    *(.rodata*)
  }

  . = 0x18000;
  .data :
  {
    *(.data*)
    *(.bss*)
  }

  /DISCARD/ :
  {
    *(.comment*)
    *(.note*)
    *(.eh_frame*)
  }
}

/* Existing plugin global that stores the API pointer. */
plugin_api_global = 0x0000b048;
