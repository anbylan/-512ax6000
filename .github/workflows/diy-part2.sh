
#!/bin/bash

echo "开始执行自定义修改..."

# 1. 修改 512MB 分区
DTS_FILE="target/linux/mediatek/dts/mt7986a-xiaomi-redmi-router-ax6000-ubootmod.dts"

if [ -f "$DTS_FILE" ]; then
    sed -i 's/reg = <0x600000 0x6e00000>/reg = <0x600000 0x1ea00000>/' "$DTS_FILE"
    echo "✓ 512MB 分区修改完成"
else
    echo "⚠ 未找到 DTS 文件，尝试搜索..."
    find target/linux/mediatek -name "*ax6000*.dts*" -exec grep -l "0x6e00000" {} \;
fi

# 2. 添加 OpenClash
rm -rf package/luci-app-openclash
git clone --depth=1 -b dev https://github.com/vernesong/OpenClash.git package/luci-app-openclash

# 3. 添加应用过滤
rm -rf package/OpenAppFilter
git clone --depth=1 https://github.com/destan19/OpenAppFilter.git package/OpenAppFilter

# 4. 添加 Argon 主题
rm -rf package/luci-theme-argon
git clone --depth=1 -b 18.06 https://github.com/jerrykuku/luci-theme-argon.git package/luci-theme-argon

# 5. 修改默认 IP 为 192.168.6.1
sed -i 's/192.168.1.1/192.168.6.1/g' package/base-files/files/bin/config_generate

# 6. 设置默认主题为 Argon
sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile 2>/dev/null || true
sed -i 's/+luci-theme-bootstrap/+luci-theme-argon/g' feeds/luci/collections/luci/Makefile 2>/dev/null || true

echo "自定义修改完成（已启用 Argon 主题 + 默认 IP 192.168.6.1）"
