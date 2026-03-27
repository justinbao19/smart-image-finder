#!/bin/bash
# Smart Image Finder - 图片验证脚本
# 用法: ./verify.sh <图片文件或URL>

TARGET="$1"

if [ -z "$TARGET" ]; then
    echo "用法: $0 <图片文件或URL>"
    exit 1
fi

# 如果是 URL，先检查 HTTP 状态
if [[ "$TARGET" == http* ]]; then
    echo "检查 URL: $TARGET"
    echo ""
    
    # HTTP 状态
    STATUS=$(curl -sI --max-time 10 "$TARGET" | head -1)
    echo "HTTP 状态: $STATUS"
    
    # Content-Type
    CTYPE=$(curl -sI --max-time 10 "$TARGET" | grep -i "content-type" | head -1)
    echo "内容类型: $CTYPE"
    
    # Content-Length
    CLEN=$(curl -sI --max-time 10 "$TARGET" | grep -i "content-length" | head -1)
    echo "文件大小: $CLEN"
    
    # 判断结果
    echo ""
    if echo "$STATUS" | grep -q "200"; then
        if echo "$CTYPE" | grep -qi "image"; then
            echo "✅ URL 可用，是图片"
        else
            echo "⚠️ URL 可用，但不是图片类型"
        fi
    else
        echo "❌ URL 不可用"
    fi
else
    # 本地文件
    echo "检查文件: $TARGET"
    echo ""
    
    if [ ! -f "$TARGET" ]; then
        echo "❌ 文件不存在"
        exit 1
    fi
    
    # 文件类型
    TYPE=$(file "$TARGET")
    echo "文件类型: $TYPE"
    
    # 文件大小
    SIZE=$(ls -lh "$TARGET" | awk '{print $5}')
    echo "文件大小: $SIZE"
    
    # 图片尺寸
    if command -v identify &> /dev/null; then
        DIMS=$(identify -format '%wx%h' "$TARGET" 2>/dev/null || echo "无法识别")
        echo "图片尺寸: $DIMS"
    fi
    
    # 判断结果
    echo ""
    if echo "$TYPE" | grep -qiE "JPEG|PNG|WEBP|GIF"; then
        echo "✅ 是有效的图片文件"
    else
        echo "❌ 不是图片文件"
    fi
fi
