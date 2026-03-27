---
name: smart-image-finder
description: |
  智能图片搜索与下载工具。支持三种获取方式：新闻网站高清图提取、Brave 图片搜索、AI 生图。
  适用场景：公众号配图、文章插图、新闻配图、Dashboard 展示。
  触发词：找图、配图、搜图、下载图片、新闻图片、AI生图
version: 1.0.0
author: Justin
---

# Smart Image Finder - 智能图片搜索工具

为文章、公众号、Dashboard 等场景提供高质量配图的完整解决方案。

## 核心能力

| 方法 | 适用场景 | 优点 | 缺点 |
|------|----------|------|------|
| **新闻网站提取** | 特定新闻事件配图 | 真实、高清、新闻性强 | 需要知道来源 |
| **Brave 图片搜索** | 通用关键词配图 | 快速、免费、相关度高 | 质量参差不齐 |
| **AI 生图** | 概念图、创意图 | 完全定制 | 需要好的提示词 |

---

## 方法一：新闻网站高清图提取

### 推荐来源（经测试可直接下载）

#### AI/科技赛道
| 来源 | CDN 格式 | 高清参数 | 示例 |
|------|----------|----------|------|
| **TechCrunch** | `techcrunch.com/wp-content/uploads/` | `?w=2048` | 最稳定 ✅ |
| **Bloomberg** | `assets.bwbx.io/images/` | 直接高清 | WebP 格式 |

#### 政治/国际赛道
| 来源 | CDN 格式 | 高清参数 | 示例 |
|------|----------|----------|------|
| **Reuters** | `reuters.com/resizer/v2/` | `?width=3000&quality=100` | 最稳定 ✅ |
| **BBC** | `ichef.bbci.co.uk/news/1024/` | `/1024/` 可用 | 限制 1024 |
| **NBC News** | `media-cldnry.s-nbcnews.com/image/` | 直接下载 | 中等尺寸 |
| **France24** | `s.france24.com/media/display/` | `w:1920` | 可调高清 ✅ |

#### 航天/科学赛道
| 来源 | CDN 格式 | 高清参数 | 示例 |
|------|----------|----------|------|
| **Spaceflight Now** | `spaceflightnow.com/wp-content/uploads/` | 去掉尺寸后缀 | WordPress 标准 |

#### 中文来源
| 来源 | CDN 格式 | 备注 |
|------|----------|------|
| **澎湃** | `imagepphcloud.thepaper.cn/pph/image/` | 直接下载 ✅ |

### 无法直接下载的来源

| 来源 | 问题 | 解决方案 |
|------|------|----------|
| Guardian | URL 签名验证 | 手动右键保存 |
| The Verge | CDN 格式复杂 | 用 Brave 搜索替代 |
| Wired | 页面防护 | 手动保存 |
| CNN | URL 提取困难 | 用 Brave 搜索替代 |
| AP News | 调参返回小图 | 手动保存原图 |

### 使用流程

```bash
# 1. 进入新闻页面，提取图片 URL
# 在浏览器控制台运行：
const imgs = document.querySelectorAll('img');
Array.from(imgs)
  .filter(img => img.naturalWidth > 800)
  .map(img => ({src: img.src, w: img.naturalWidth, h: img.naturalHeight}));

# 2. 下载图片（以 Reuters 为例）
curl -sL -o output.jpg "https://www.reuters.com/resizer/v2/xxx.jpg?width=3000&quality=100"

# 3. 验证
file output.jpg  # 应显示 JPEG image data
```

### 高清参数速查

```bash
# Reuters
?width=3000&quality=100

# TechCrunch
?w=2048

# BBC (替换 URL 中的数字)
/1024/ → 最大只能 1024

# France24
w:1920

# NBC News (URL 参数)
t_fit-1500w
```

---

## 方法二：Brave 图片搜索

适用于：快速找通用配图、不关心具体来源时。

### 基本用法

```bash
# 设置 API Key（首次）
export BRAVE_API_KEY="你的API密钥"

# 搜索图片
curl -s "https://api.search.brave.com/res/v1/images/search?q=关键词&count=10" \
  -H "X-Subscription-Token: $BRAVE_API_KEY" | jq '.results[] | {title, url: .properties.url, width: .properties.width}'
```

### 搜索技巧

1. **加年份**：`SpaceX Starship 2025` 比 `SpaceX Starship` 更精准
2. **加事件词**：`Keir Starmer Xi Jinping Beijing handshake` 比 `UK China meeting` 更精准
3. **加来源限定**：`site:reuters.com Trump tariff` 限定来源

### 验证图片可访问

```bash
# 检查 URL 是否返回 200
curl -sI "$IMAGE_URL" | head -1
# 应该返回：HTTP/2 200

# 检查内容类型
curl -sI "$IMAGE_URL" | grep -i content-type
# 应该返回：content-type: image/jpeg 或 image/png
```

### 下载并验证

```bash
curl -sL -o image.jpg "$IMAGE_URL"
file image.jpg  # 应显示图片类型，不是 HTML
```

---

## 方法三：AI 生图

适用于：概念图、创意配图、找不到合适真实图片时。

### 免费方案：Pollinations

```bash
# 生成图片（完全免费，无需 API Key）
curl -sL -o output.jpg "https://image.pollinations.ai/prompt/描述文字?width=1920&height=1080&nologo=true"

# 示例：生成科技风格的 AI 概念图
curl -sL -o ai-concept.jpg "https://image.pollinations.ai/prompt/futuristic%20AI%20chip%20glowing%20blue%20on%20dark%20background%20minimalist%20tech%20style?width=1920&height=1080&nologo=true"
```

### 提示词要点

```
# 好的提示词结构
{主体} + {风格} + {色调} + {构图} + {排除项}

# 示例
"Sam Altman speaking at conference, professional photo, warm lighting, 
 shallow depth of field, high resolution, no text no watermark"

# 16:9 封面图
"... 16:9 aspect ratio, horizontal composition, clean space on right for text overlay"

# 避免生成乱码文字
"... no text, no letters, no words, no watermarks"
```

### 各平台适配

| 平台 | 提示词语言 | 尺寸参数 | 特点 |
|------|-----------|----------|------|
| Pollinations | 英文 | width/height | 免费无限制 |
| 即梦 | 中文 | 16:9/1:1 | 中文场景理解好 |
| DALL-E | 英文 | 1792x1024 | 质量最高 |

---

## 完整工作流示例

### 场景：为"英国首相访华"文章配图

```bash
# 方案 A：从 Reuters 获取高清新闻图
# 1. Google 搜索 "Keir Starmer Xi Jinping Beijing site:reuters.com"
# 2. 进入 Reuters 文章，提取图片 URL
# 3. 调整参数下载高清版
curl -sL -o starmer-xi.jpg "https://www.reuters.com/resizer/v2/xxx.jpg?width=3000&quality=100"

# 方案 B：Brave 快速搜索
curl -s "https://api.search.brave.com/res/v1/images/search?q=Keir%20Starmer%20Xi%20Jinping%202025&count=5" \
  -H "X-Subscription-Token: $BRAVE_API_KEY" | jq -r '.results[0].properties.url'

# 方案 C：AI 生成概念图（如果找不到合适的真实图片）
curl -sL -o uk-china.jpg "https://image.pollinations.ai/prompt/British%20and%20Chinese%20flags%20together%20diplomatic%20meeting%20concept%20minimalist?width=1920&height=1080&nologo=true"
```

---

## 快速参考卡片

### 按场景选方法

| 需求 | 推荐方法 | 理由 |
|------|----------|------|
| 特定新闻事件 | 新闻网站提取 | 真实、权威 |
| 通用概念配图 | Brave 搜索 | 快速、免费 |
| 找不到合适图 | AI 生图 | 完全定制 |
| 公众号封面 | AI 生图 | 可控留白 |
| Dashboard 新闻 | Brave 搜索 | 自动化友好 |

### 图片质量检查清单

- [ ] 分辨率 ≥ 1200px 宽
- [ ] 文件大小 > 50KB（太小可能是缩略图）
- [ ] file 命令确认是图片（不是 HTML）
- [ ] 无水印
- [ ] 无版权问题（新闻图用于引用评论）

---

## 故障排除

| 问题 | 原因 | 解决方案 |
|------|------|----------|
| curl 下载返回 HTML | 防盗链/签名 | 手动右键保存 |
| 图片 403 | URL 过期 | 重新获取 URL |
| 图片模糊 | 下载了缩略图 | 调整高清参数 |
| Brave 搜索无结果 | 关键词太具体 | 简化关键词 |
