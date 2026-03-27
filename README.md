# Smart Image Finder 🖼️

A complete image search and download solution for AI agents — find high-quality images for articles, dashboards, and content creation.

**🚀 No browser required** — all operations run in background via CLI.

## ✨ Features

- **Three acquisition methods**: News site extraction, Brave image search, AI generation
- **11+ verified sources**: Reuters, TechCrunch, Bloomberg, BBC, NBC News, and more
- **HD parameter optimization**: Best download parameters for each source
- **Pure CLI workflow**: No browser needed, runs entirely in background
- **Complete troubleshooting**: Common issues and solutions

## 🎯 Use Cases

| Scenario | Recommended Method |
|----------|-------------------|
| Article illustrations | News site extraction / AI generation |
| News thumbnails | News site extraction |
| Dashboard display | Brave image search |
| Concept/creative images | AI generation |

## 🚀 Quick Start

### Method 1: Extract from News Sites (No Browser)

```bash
# Extract image URL from page HTML
IMG_URL=$(curl -sL "https://www.reuters.com/article/..." | \
  grep -oE 'https://www\.reuters\.com/resizer/v2/[^"]+\.jpg' | head -1)

# Download with HD parameters
curl -sL -o photo.jpg "${IMG_URL}?width=3000&quality=100"

# Verify
file photo.jpg
```

### Method 2: Brave Image Search (No Browser)

```bash
export BRAVE_API_KEY="your_key"

# Search and download in one line
IMG_URL=$(curl -s "https://api.search.brave.com/res/v1/images/search?q=SpaceX%20Starship%202025&count=1" \
  -H "X-Subscription-Token: $BRAVE_API_KEY" | jq -r '.results[0].properties.url')
curl -sL -o spacex.jpg "$IMG_URL"
```

### Method 3: AI Generation (No Browser)

```bash
# Pollinations - completely free, no API key
curl -sL -o cover.jpg "https://image.pollinations.ai/prompt/futuristic%20AI%20concept%20minimalist%20tech%20style?width=1920&height=1080&nologo=true"
```

## 📊 Supported News Sources

### ✅ Direct Download Works

| Source | Category | Grep Pattern |
|--------|----------|--------------|
| Reuters | Politics/International | `reuters\.com/resizer/v2/[^"]+\.jpg` |
| TechCrunch | Tech/AI | `techcrunch\.com/wp-content/uploads/[^"]+\.jpg` |
| Bloomberg | Business | `assets\.bwbx\.io/images/[^"]+\.(jpg\|webp)` |
| BBC | International | `ichef\.bbci\.co\.uk/news/[0-9]+/[^"]+\.jpg` |
| France24 | International | `s\.france24\.com/media/display/[^"]+\.jpg` |
| Spaceflight Now | Space | `spaceflightnow\.com/wp-content/uploads/[^"]+\.jpg` |
| ThePaper | Chinese | `imagepphcloud\.thepaper\.cn/pph/image/[^"]+\.jpg` |

### ⚠️ Requires Manual Save or Alternative

| Source | Issue | Solution |
|--------|-------|----------|
| Guardian | URL signature | Use Brave search |
| The Verge | Complex CDN | Use Brave search |
| CNN | JS rendering | Use Brave search |
| AP News | Params fail | Manual save |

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

# Check dimensions (requires ImageMagick)
identify -format '%wx%h' downloaded.jpg
```

## 🔧 Requirements

- `curl` - HTTP requests
- `grep` - Pattern extraction
- `jq` - JSON parsing (for Brave search)
- `file` - File type detection

## 📄 License

MIT

## 🤝 Contributing

Issues and PRs welcome:
- Add new verified image sources
- Update outdated CDN formats
- Improve extraction patterns
