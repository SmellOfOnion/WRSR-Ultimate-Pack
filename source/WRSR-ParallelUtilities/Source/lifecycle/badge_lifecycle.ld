SECTIONS
{
  . = 0x180079a10;
  .fix : { *(.fix) }
  /DISCARD/ : { *(.note*) *(.comment) *(.eh_frame*) }
}

host_api                    = 0x180010008;
guide_mode                  = 0x1800100b0;
live_controller             = 0x180040598;
badge_acquisition_attempted = 0x18007660c;
cached_badge_texture        = 0x180076610;
last_renderer               = 0x180076618;
last_texture_manager        = 0x180076620;
last_controller             = 0x180076628;
last_mode                   = 0x180076630;
