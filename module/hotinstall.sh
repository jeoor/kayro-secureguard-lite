#!/system/bin/sh
# KSU 3.3.2 hot install：安装完成后立即尝试卸载，不等重启。
T=oplus_secure_guard_new
if [ -r /proc/modules ]; then
    grep -q "^$T " /proc/modules 2>/dev/null
    if [ "$?" -eq 0 ]; then
        /system/bin/rmmod "$T" 2>/dev/null
    fi
    grep -q "^$T " /proc/modules 2>/dev/null
    if [ "$?" -eq 0 ]; then
        desc="⚠️ 未卸载 · hot"
    else
        desc="✅ 已完成卸载 · hot"
    fi
    KSU_MODULE=kayro_secureguard /data/adb/ksud module config set --temp override.description "$desc" >/dev/null 2>&1
fi
exit 0
