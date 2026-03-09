#!/bin/bash

echo "================================================"
echo "   Chrome 缓存大小查看工具"
echo "================================================"
echo ""
echo "正在计算缓存大小，请稍候..."
echo ""

total_size=0

# 检查主缓存目录
if [ -d ~/Library/Caches/Google/Chrome ]; then
    size=$(du -sh ~/Library/Caches/Google/Chrome 2>/dev/null | cut -f1)
    echo "📁 主缓存目录: $size"
else
    echo "📁 主缓存目录: 不存在"
fi

# 检查 Default/Cache
if [ -d ~/Library/Application\ Support/Google/Chrome/Default/Cache ]; then
    size=$(du -sh ~/Library/Application\ Support/Google/Chrome/Default/Cache 2>/dev/null | cut -f1)
    echo "📁 Default/Cache: $size"
else
    echo "📁 Default/Cache: 不存在"
fi

# 检查 Default/Code Cache
if [ -d ~/Library/Application\ Support/Google/Chrome/Default/Code\ Cache ]; then
    size=$(du -sh ~/Library/Application\ Support/Google/Chrome/Default/Code\ Cache 2>/dev/null | cut -f1)
    echo "📁 Default/Code Cache: $size"
else
    echo "📁 Default/Code Cache: 不存在"
fi

# 检查 Service Worker
if [ -d ~/Library/Application\ Support/Google/Chrome/Default/Service\ Worker ]; then
    size=$(du -sh ~/Library/Application\ Support/Google/Chrome/Default/Service\ Worker 2>/dev/null | cut -f1)
    echo "📁 Service Worker: $size"
else
    echo "📁 Service Worker: 不存在"
fi

# 检查 Chrome Canary
if [ -d ~/Library/Caches/Google/Chrome\ Canary ]; then
    size=$(du -sh ~/Library/Caches/Google/Chrome\ Canary 2>/dev/null | cut -f1)
    echo "📁 Chrome Canary 缓存: $size"
fi

echo ""
echo "================================================"
echo "💡 提示："
echo "   • 如果缓存超过 1GB，清理可能需要 30 秒到几分钟"
echo "   • 缓存越大，清理时间越长，这是正常的"
echo "   • 清理时请耐心等待，看到'完成'提示即可"
echo "================================================"
echo ""
echo "按任意键关闭此窗口..."
read
