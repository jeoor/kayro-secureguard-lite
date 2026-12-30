#!/system/bin/sh
# KSU late-load 阶段：initrc 不可用，尽早尝试卸载目标。
T=oplus_secure_guard_new
if [ ! -r /proc/modules ]; then
    exit 0
fi
grep -q "^$T " /proc/modules 2>/dev/null
if [ "$?" -eq 0 ]; then
    /system/bin/rmmod "$T" 2>/dev/null
fi
exit 0
