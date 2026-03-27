#!/bin/bash
# Smart Image Finder - 批量下载脚本
# 用法: ./download.sh <URL> [输出文件名]

set -e

URL="$1"
OUTPUT="${2:-downloaded_$(date +%s).jpg}"

if [ -z "$URL" ]; then
    echo "用法: $0 <图片URL> [输出文件名]"
    echo ""
    echo "示例:"
    echo "  $0 'https://www.reuters.com/resizer/v2/xxx.jpg?width=1920' photo.jpg"
    exit 1
fi

echo "下载中: $URL"
curl -sL --max-time 30 -o "$OUTPUT" "$URL"

# 验证
TYPE=$(file "$OUTPUT" | grep -oE "JPEG|PNG|WEBP|GIF" | head -1)

if [ -n "$TYPE" ]; then
    SIZE=$(ls -lh "$OUTPUT" | awk '{print $5}')
    echo "✅ 下载成功: $OUTPUT ($TYPE, $SIZE)"
    
    # 如果有 identify 命令，显示尺寸
    if command -v identify &> /dev/null; then
        DIMS=$(identify -format '%wx%h' "$OUTPUT" 2>/dev/null || echo "未知")
        echo "   尺寸: $DIMS"
    fi
else
    echo "❌ 下载失败: 返回的不是图片文件"
    echo "   文件类型: $(file "$OUTPUT")"
    rm -f "$OUTPUT"
    exit 1
fi
