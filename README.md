# Smart Image Finder 🖼️

A complete image search and download solution for AI agents — find high-quality images for articles, dashboards, and content creation.

## ✨ Features

- **Three acquisition methods**: News site extraction, Brave image search, AI generation
- **11+ verified sources**: Reuters, TechCrunch, Bloomberg, BBC, NBC News, and more
- **HD parameter optimization**: Best download parameters for each source
- **Complete troubleshooting**: Common issues and solutions

## 🎯 Use Cases

| Scenario | Recommended Method |
|----------|-------------------|
| Article illustrations | News site extraction / AI generation |
| News thumbnails | News site extraction |
| Dashboard display | Brave image search |
| Concept/creative images | AI generation |

## 🚀 Quick Start

### Method 1: Extract from News Sites

```bash
# Reuters (Politics/International)
curl -sL -o photo.jpg "https://www.reuters.com/resizer/v2/xxx.jpg?width=3000&quality=100"

# TechCrunch (Tech)
curl -sL -o photo.jpg "https://techcrunch.com/wp-content/uploads/xxx.jpg?w=2048"

# Bloomberg (Business)
curl -sL -o photo.webp "https://assets.bwbx.io/images/users/xxx.webp"
```

### Method 2: Brave Image Search

```bash
export BRAVE_API_KEY="your_key"

curl -s "https://api.search.brave.com/res/v1/images/search?q=SpaceX%20Starship%202025&count=5" \
  -H "X-Subscription-Token: $BRAVE_API_KEY" | jq -r '.results[0].properties.url'
```

### Method 3: AI Generation (Pollinations, Free)

```bash
curl -sL -o cover.jpg "https://image.pollinations.ai/prompt/futuristic%20AI%20concept%20minimalist%20tech%20style?width=1920&height=1080&nologo=true"
```

## 📊 Supported News Sources

### ✅ Direct Download Works

| Source | Category | HD Parameters |
|--------|----------|---------------|
| Reuters | Politics/International | `?width=3000&quality=100` |
| TechCrunch | Tech/AI | `?w=2048` |
| Bloomberg | Business | Direct HD |
| BBC | International | `/1024/` |
| NBC News | International | Direct download |
| France24 | International | `w:1920` |
| Spaceflight Now | Space | WordPress standard |
| ThePaper | Chinese | Direct download |

### ⚠️ Requires Manual Save

| Source | Issue |
|--------|-------|
| Guardian | URL signature validation |
| The Verge | Complex CDN format |
| CNN | URL extraction difficult |
| AP News | Parameter adjustment fails |

## 📁 File Structure

```
smart-image-finder/
├── SKILL.md          # AI Agent guide (main file)
├── README.md         # This document
└── scripts/
    ├── download.sh   # Batch download script
    └── verify.sh     # Image verification script
```

## 💡 Best Practices

### Search Tips

```bash
# ❌ Too broad
"technology meeting"

# ✅ Add year and specific event
"Keir Starmer Xi Jinping Beijing January 2025"

# ✅ Restrict to source
"site:reuters.com Trump tariff announcement"
```

### Image Verification

```bash
# Confirm it's an image, not HTML
file downloaded.jpg
# Should output: JPEG image data, ...

# Check dimensions
identify -format '%wx%h' downloaded.jpg
# Should output: 1920x1080 or larger
```

### AI Generation Prompts

```
# Good structure
{subject} + {style} + {color tone} + {composition} + {exclusions}

# Example
"AI robot in modern office, minimalist style, blue and white tones, 
 16:9 horizontal, clean space on left for text, no text no watermark"
```

## 🔧 Requirements

- `curl` - HTTP requests
- `jq` - JSON parsing (optional)
- `file` - File type detection
- `identify` - Image dimension detection (ImageMagick, optional)

## 📄 License

MIT

## 🤝 Contributing

Issues and PRs welcome:
- Add new verified image sources
- Update outdated CDN formats
- Improve download scripts
