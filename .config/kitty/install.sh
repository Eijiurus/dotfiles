#!/bin/bash
# ============================================================
# Kitty 字体一键安装脚本 (Ubuntu 24.04 LTS)
# 安装: Maple Mono NF CN + Symbols Nerd Font Mono
# 用法: chmod +x install_kitty_fonts.sh && ./install_kitty_fonts.sh
# ============================================================

set -e
FONT_DIR="$HOME/.local/share/fonts"
TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

mkdir -p "$FONT_DIR"

echo "============================================"
echo "  Kitty 字体安装脚本 (Ubuntu 24.04)"
echo "============================================"
echo ""

# ── 1. 安装 Maple Mono NF CN ──
echo "📦 [1/2] 下载 Maple Mono NF CN ..."
MAPLE_URL="https://github.com/subframe7536/maple-font/releases/latest/download/MapleMono-NF-CN.zip"
curl -fSL --progress-bar -o "$TEMP_DIR/MapleMono-NF-CN.zip" "$MAPLE_URL"
echo "   解压中..."
unzip -qo "$TEMP_DIR/MapleMono-NF-CN.zip" -d "$TEMP_DIR/maple"
find "$TEMP_DIR/maple" \( -name "*.ttf" -o -name "*.otf" \) -exec cp {} "$FONT_DIR/" \;
echo "   ✅ Maple Mono NF CN 安装完成"
echo ""

# ── 2. 安装 Symbols Nerd Font Mono ──
echo "📦 [2/2] 下载 Symbols Nerd Font Mono ..."
NF_URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/NerdFontsSymbolsOnly.zip"
curl -fSL --progress-bar -o "$TEMP_DIR/NerdFontsSymbolsOnly.zip" "$NF_URL"
echo "   解压中..."
unzip -qo "$TEMP_DIR/NerdFontsSymbolsOnly.zip" -d "$TEMP_DIR/nf"
find "$TEMP_DIR/nf" \( -name "*.ttf" -o -name "*.otf" \) -exec cp {} "$FONT_DIR/" \;
echo "   ✅ Symbols Nerd Font Mono 安装完成"
echo ""

# ── 3. 刷新字体缓存 ──
echo "🔄 刷新字体缓存..."
fc-cache -fv "$FONT_DIR" > /dev/null 2>&1
echo "   ✅ 字体缓存已更新"
echo ""

# ── 4. 验证安装 ──
echo "============================================"
echo "  验证安装结果"
echo "============================================"
echo ""

echo "Maple Mono 字体:"
fc-list | grep -i "maple" | head -5 || echo "   ⚠️  未检测到 Maple Mono 字体"
echo ""

echo "Symbols Nerd Font:"
fc-list | grep -i "symbols.*nerd\|nerd.*symbols" | head -5 || echo "   ⚠️  未检测到 Symbols Nerd Font"
echo ""

echo "============================================"
echo "  ✅ 全部完成！"
echo "============================================"
echo ""
echo "字体已安装到: $FONT_DIR"
echo ""
echo "下一步:"
echo "  1. 如果 Kitty 正在运行，按 Ctrl+Shift+F5 重载配置"
echo "  2. 或者关闭并重新打开 Kitty"
echo "  3. 验证: kitty +list-fonts | grep -i 'maple\|symbol'"
echo ""
