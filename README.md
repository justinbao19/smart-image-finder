# Smart Image Finder 🖼️

智能图片搜索与下载工具 —— 为 AI Agent 提供高质量配图的完整解决方案。

## ✨ 特性

- **三种获取方式**：新闻网站提取、Brave 图片搜索、AI 生图
- **11+ 个可靠来源**：Reuters、TechCrunch、Bloomberg、BBC、NBC News 等
- **高清参数优化**：每个来源的最佳下载参数
- **完整故障排除**：常见问题及解决方案

## 🎯 适用场景

| 场景 | 推荐方法 |
|------|----------|
| 公众号配图 | 新闻网站提取 / AI 生图 |
| 新闻文章插图 | 新闻网站提取 |
| Dashboard 展示 | Brave 图片搜索 |
| 概念/创意图 | AI 生图 |

## 🚀 快速开始

### 方法一：从新闻网站提取高清图

```bash
# Reuters（政治/国际）
curl -sL -o photo.jpg "https://www.reuters.com/resizer/v2/xxx.jpg?width=3000&quality=100"

# TechCrunch（科技）
curl -sL -o photo.jpg "https://techcrunch.com/wp-content/uploads/xxx.jpg?w=2048"

# Bloomberg（商业）
curl -sL -o photo.webp "https://assets.bwbx.io/images/users/xxx.webp"
```

### 方法二：Brave 图片搜索

```bash
export BRAVE_API_KEY="你的密钥"

curl -s "https://api.search.brave.com/res/v1/images/search?q=SpaceX%20Starship%202025&count=5" \
  -H "X-Subscription-Token: $BRAVE_API_KEY" | jq -r '.results[0].properties.url'
```

### 方法三：AI 生图（Pollinations，免费）

```bash
curl -sL -o cover.jpg "https://image.pollinations.ai/prompt/futuristic%20AI%20concept%20minimalist%20tech%20style?width=1920&height=1080&nologo=true"
```

## 📊 支持的新闻来源

### ✅ 可直接下载

| 来源 | 赛道 | 高清参数 |
|------|------|----------|
| Reuters | 政治/国际 | `?width=3000&quality=100` |
| TechCrunch | AI/科技 | `?w=2048` |
| Bloomberg | 商业 | 直接高清 |
| BBC | 国际 | `/1024/` |
| NBC News | 国际 | 直接下载 |
| France24 | 国际 | `w:1920` |
| Spaceflight Now | 航天 | WordPress 标准 |
| 澎湃 | 中文 | 直接下载 |

### ⚠️ 需手动保存

| 来源 | 原因 |
|------|------|
| Guardian | URL 签名验证 |
| The Verge | CDN 格式复杂 |
| CNN | URL 提取困难 |
| AP News | 参数调整无效 |

## 📁 文件结构

```
smart-image-finder/
├── SKILL.md          # AI Agent 使用指南（主文件）
├── README.md         # 本文档
└── scripts/
    ├── download.sh   # 批量下载脚本
    └── verify.sh     # 图片验证脚本
```

## 💡 最佳实践

### 搜索技巧

```bash
# ❌ 太泛
"technology meeting"

# ✅ 加年份和具体事件
"Keir Starmer Xi Jinping Beijing January 2025"

# ✅ 限定来源
"site:reuters.com Trump tariff announcement"
```

### 图片验证

```bash
# 确认是图片不是 HTML
file downloaded.jpg
# 应输出：JPEG image data, ...

# 检查尺寸
identify -format '%wx%h' downloaded.jpg
# 应输出：1920x1080 或更大
```

### AI 生图提示词

```
# 好的结构
{主体} + {风格} + {色调} + {构图} + {排除项}

# 示例
"AI robot in modern office, minimalist style, blue and white tones, 
 16:9 horizontal, clean space on left for text, no text no watermark"
```

## 🔧 环境要求

- `curl` - HTTP 请求
- `jq` - JSON 解析（可选）
- `file` - 文件类型检测
- `identify` - 图片尺寸检测（ImageMagick，可选）

## 📄 License

MIT

## 🤝 贡献

欢迎提交 Issue 和 PR：
- 新增可靠图片来源
- 更新失效的 CDN 格式
- 改进下载脚本
