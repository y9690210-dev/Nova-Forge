#!/system/bin/sh
MODDIR="${0%/*}"
BASE="/data/adb/novamouse"
LOG="$BASE/diagnostic.txt"

mkdir -p "$BASE"
chmod 0700 "$BASE"
{
  echo "Nova Mouse Root 0.1.0"
  echo "Started: $(date 2>/dev/null)"
  echo "Android: $(getprop ro.build.version.release)"
  echo "SDK: $(getprop ro.build.version.sdk)"
  echo "Device: $(getprop ro.product.device)"
  echo "Kernel: $(uname -r)"
  echo
  echo "=== Input devices (getevent -lp) ==="
  if command -v getevent >/dev/null 2>&1; then
    getevent -lp 2>&1
  else
    echo "getevent not available"
  fi
  echo
  echo "=== Android input service (dumpsys input) ==="
  if command -v dumpsys >/dev/null 2>&1; then
    dumpsys input 2>&1
  else
    echo "dumpsys not available"
  fi
  echo
  echo "=== uinput availability ==="
  if [ -e /dev/uinput ]; then
    ls -l /dev/uinput 2>&1
  elif [ -e /dev/input/uinput ]; then
    ls -l /dev/input/uinput 2>&1
  else
    echo "No visible uinput node"
  fi
  echo
  echo "Diagnostic completed. No input settings or events were changed."
} > "$LOG"

chmod 0600 "$LOG"
log -t NovaMouse "Diagnostic complete: $LOG"
exit 0
