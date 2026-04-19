---
name: volc-image-gen
description: Generate images using Volcengine (火山引擎) Ark API with doubao-seedream model. Use when the user asks to generate, create, or draw images, pictures, or photos via AI. Supports text-to-image generation with various sizes and styles. Triggers on phrases like "生成图片", "画一张", "generate image", "create image", "画个图".
---

# Volc Image Generation

Generate images via Volcengine Ark API (doubao-seedream-5-0).

## API Details

- **Endpoint**: `https://ark.cn-beijing.volces.com/api/v3/images/generations`
- **Auth**: `Authorization: Bearer $ARK_API_KEY`
- **Model**: `doubao-seedream-5-0-260128`

## Usage

Call `scripts/generate.sh` to generate images:

```bash
bash scripts/generate.sh "<prompt>" [size] [output_path]
```

### Parameters

| Param | Default | Description |
|-------|---------|-------------|
| prompt | (required) | Image description in Chinese or English |
| size | `2048x2048` | Minimum 3686400 pixels. Options: `2048x2048`, `1920x1080`, `1280x720` (with watermark), `2K` |
| output_path | (none) | If provided, download image to this path |

### Examples

```bash
# Basic generation
bash scripts/generate.sh "一只可爱的猫咪"

# With size and download
bash scripts/generate.sh "赛博朋克城市" "2048x2048" "./output.png"
```

### Output

Script outputs JSON with `url` field. When `output_path` is given, the image is downloaded to that path.

## Workflow

1. Construct a descriptive prompt (enhance if user's request is brief)
2. Run `scripts/generate.sh` with appropriate size
3. Return the URL or file path to the user via `MEDIA:` directive
