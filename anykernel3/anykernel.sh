### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## Tailored for Xiaomi 12 Pro (zeus) running BlueOS 1.0 (5.10.269-gki-geff4b40407a1)

properties() { '
kernel.string=SukiSU-Nova + SUSFS (5.10.269-gki) for BlueOS 1.0 zeus
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=1
do.check_boot_version=0
device.name1=zeus
device.name2=zeus_global
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

block=boot;
is_slot_device=1;
ramdisk_compression=auto;
patch_vbmeta_flag=auto;
no_magisk_check=1;

. tools/ak3-core.sh;

ui_print " "
ui_print "  Device        : Xiaomi 12 Pro (zeus)"
ui_print "  Target ROM    : BlueOS 1.0 (5.10.269-gki-geff4b40407a1)"
ui_print "  Active Slot   : $SLOT"
ui_print " "

split_boot;

cur_ver=$(strings "$SPLITIMG/kernel" 2>/dev/null | grep -m1 "^Linux version 5\.10\." | awk '{print $3}')
[ -n "$cur_ver" ] || cur_ver=$(uname -r)
ui_print "  Current Kernel: $cur_ver"

case "$cur_ver" in
  5.10.269-gki-geff4b40407a1*)
    ui_print "  Kernel vermagic matched!"
    ;;
  *)
    ui_print "  ! Warning: current kernel is $cur_ver (expected 5.10.269-gki-geff4b40407a1)."
    ui_print "  ! Proceeding only if you are sure vendor_dlkm matches."
    ;;
esac

if [ -f "$SPLITIMG/ramdisk.cpio" ]; then
  unpack_ramdisk;
  # If ramdisk previously had LKM kernelsu.ko / ksuinit, remind user cleanly
  if [ -f "$RAMDISK/kernelsu.ko" ]; then
    ui_print "  - Removing old LKM kernelsu.ko from ramdisk to avoid conflict with built-in KSU..."
    rm -f "$RAMDISK/kernelsu.ko"
    if [ -f "$RAMDISK/init.real" ]; then
      mv -f "$RAMDISK/init.real" "$RAMDISK/init"
      ui_print "  - Restored original ramdisk init."
    fi
  fi
  write_boot;
else
  flash_boot;
fi

ui_print " "
ui_print "  Done! Built-in SukiSU-Nova kernel flashed to boot$SLOT."
ui_print " "
