#!/bin/bash
# diy-part2.sh —— 在 feeds update / install 之后执行
cd "$(dirname "$0")" || exit 1

# 1) 把 Argon 设为默认主题（进后台即中文 Argon，无需手动切换）
LUCI_CFG="feeds/luci/modules/luci-base/root/etc/config/luci"
if [ -f "$LUCI_CFG" ]; then
    sed -i 's#option mediaurlbase.*#option mediaurlbase /luci-static/argon#' "$LUCI_CFG" 2>/dev/null || true
    echo "默认主题已设为 Argon"
fi

# 2)（可选）开机自动点亮 RGB 灯为蓝色。
#    你已验证过本地固件用这几条命令能点亮；如需云编译版也自动亮，取消下面注释。
#    注意：只动 /etc/rc.local 用户态，不碰内核 default-on（那会导致无法启动）。
# RC="package/base-files/files/etc/rc.local"
# if [ -f "$RC" ]; then
#     sed -i '/exit 0/i echo none > /sys/class/leds/rgb:status/trigger\necho 255 > /sys/class/leds/rgb:status/brightness\necho "0 0 255" > /sys/class/leds/rgb:status/multi_intensity' "$RC"
# fi

echo "diy-part2 完成"
