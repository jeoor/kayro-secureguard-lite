#!/system/bin/sh
prop="$MODPATH/module.prop"
version=$(sed -n 's/^version=//p' "$prop" 2>/dev/null)
author=$(sed -n 's/^author=//p' "$prop" 2>/dev/null)
ui_print "Kayro SecureGuard Lite ${version:-unknown}"
ui_print "Author : ${author:-unknown}"
ui_print "KSU    : ${KSU_VER:-unknown} / ${KSU_RUNTIME_MODE:-unknown}"
ui_print "Target : oplus_secure_guard_new"
ui_print "Boot   : post-fs 自动卸载 + boot_completed 兜底"
ui_print "Action : 点击运行检测"
if [ "$KSU" != "true" ]; then
    ui_print "WARN   : KernelSU not detected; this module is KSU-only."
fi
if [ "$KSU_RUNTIME_MODE" = "late-load" ] || [ "$KSU_LATE_LOAD" = "1" ]; then
    ui_print "WARN   : KernelSU late-load; initrc injection unavailable."
    if [ "$KSU_HAS_HOT_INSTALL" = "true" ]; then
        export MODULE_HOT_INSTALL_REQUEST=true
        export MODULE_HOT_RUN_SCRIPT=hotinstall.sh
        ui_print "WARN   : hot install requested; rmmod attempted immediately."
    else
        ui_print "WARN   : hot install unsupported; after install run 'ksud late-load'."
    fi
    ui_print "WARN   : soft reboot does not re-run initrc."
fi
