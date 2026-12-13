#!/system/bin/sh

printf '%s\n' 'Kayro · KernelSU 只读诊断'
printf '设备：%s\n' "$(getprop ro.product.model)"
printf 'Android：%s\n' "$(getprop ro.build.version.release)"
if [ "$(getprop sys.boot_completed)" = 1 ]; then
    printf '%s\n' '系统启动：已完成'
else
    printf '%s\n' '系统启动：未报告完成'
fi

ksud=/data/adb/ksud
if [ -x "$ksud" ]; then
    userspace=$("$ksud" --version 2>/dev/null) || userspace=未知
    kernel=$("$ksud" debug version 2>/dev/null) || kernel=未知
    printf 'KernelSU 用户态：%s\n' "${userspace:-未知}"
    printf '内核接口：%s\n' "${kernel#Kernel Version: }"
else
    printf '%s\n' 'KernelSU 用户态：不可用'
fi

root=/data/adb/modules
module=$root/kayro_secureguard
if [ ! -x "$root" ]; then
    printf '%s\n' 'SecureGuard Lite：模块目录不可读'
elif [ ! -d "$module" ]; then
    printf '%s\n' 'SecureGuard Lite：未安装'
elif [ -r "$module/module.prop" ]; then
    version=$(sed -n 's/^version=//p' "$module/module.prop")
    state=已安装
    if [ -e "$module/remove" ]; then
        state=待卸载
    elif [ -e "$module/disable" ]; then
        state=已禁用
    fi
    printf 'SecureGuard Lite：%s（%s）\n' "$state" "${version:-版本未知}"
else
    printf '%s\n' 'SecureGuard Lite：版本信息不可读'
fi
if [ -f /data/adb/modules_update/kayro_secureguard/module.prop ]; then
    printf '%s\n' 'SecureGuard Lite：有待生效的安装包'
fi
