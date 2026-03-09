#!/bin/bash

# 显示提示信息
echo "================================================"
echo "   Chrome 缓存清理工具 (Mac 版本)"
echo "================================================"
echo ""
echo "即将执行以下操作："
echo "1. 关闭所有 Chrome 浏览器窗口"
echo "2. 清理 Chrome 缓存文件"
echo ""
echo "按 Enter 键继续，或按 Ctrl+C 取消..."
read

# 强制关闭 Chrome 浏览器
echo "正在关闭 Chrome 浏览器..."

# 关闭普通 Chrome
if pgrep -x "Google Chrome" > /dev/null; then
    echo "• 关闭 Google Chrome..."
    killall "Google Chrome" 2>/dev/null
    echo "  ✓ 已关闭"
else
    echo "  ⊘ Google Chrome 未运行，无需关闭"
fi

# 关闭 Chrome Canary
if pgrep -x "Google Chrome Canary" > /dev/null; then
    echo "• 关闭 Google Chrome Canary..."
    killall "Google Chrome Canary" 2>/dev/null
    echo "  ✓ 已关闭"
else
    echo "  ⊘ Google Chrome Canary 未运行，无需关闭"
fi

sleep 1
echo ""

# 清理 Chrome 缓存文件
echo "正在清理缓存..."
echo ""

# 检查并清理主缓存目录
if [ -d ~/Library/Caches/Google/Chrome ]; then
    echo "• 清理主缓存目录..."
    rm -rf ~/Library/Caches/Google/Chrome/* 2>/dev/null
    echo "  ✓ 完成"
else
    echo "  ⊘ 主缓存目录不存在，跳过"
fi

# 清理默认配置的缓存
if [ -d ~/Library/Application\ Support/Google/Chrome/Default/Cache ]; then
    echo "• 清理 Default/Cache..."
    rm -rf ~/Library/Application\ Support/Google/Chrome/Default/Cache/* 2>/dev/null
    echo "  ✓ 完成"
fi

if [ -d ~/Library/Application\ Support/Google/Chrome/Default/Code\ Cache ]; then
    echo "• 清理 Default/Code Cache..."
    rm -rf ~/Library/Application\ Support/Google/Chrome/Default/Code\ Cache/* 2>/dev/null
    echo "  ✓ 完成"
fi

if [ -d ~/Library/Application\ Support/Google/Chrome/Default/Service\ Worker ]; then
    echo "• 清理 Default/Service Worker..."
    rm -rf ~/Library/Application\ Support/Google/Chrome/Default/Service\ Worker/* 2>/dev/null
    echo "  ✓ 完成"
fi

# 如果使用 Chrome Canary，也清理它的缓存
if [ -d ~/Library/Caches/Google/Chrome\ Canary ]; then
    echo "• 发现 Chrome Canary，正在清理..."
    rm -rf ~/Library/Caches/Google/Chrome\ Canary/* 2>/dev/null
    rm -rf ~/Library/Application\ Support/Google/Chrome\ Canary/Default/Cache/* 2>/dev/null
    rm -rf ~/Library/Application\ Support/Google/Chrome\ Canary/Default/Code\ Cache/* 2>/dev/null
    echo "  ✓ 完成"
fi

echo ""
echo "✅ Chrome 缓存清理完成！"
echo ""
echo "按任意键关闭此窗口..."
read
