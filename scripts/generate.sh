#!/usr/bin/env bash
# Generate an image using Volcengine Ark API (doubao-seedream)
# Usage: bash generate.sh "<prompt>" [size] [output_path]

set -euo pipefail

PROMPT="${1:?Usage: generate.sh <prompt> [size] [output_path]}"
SIZE="${2:-2048x2048}"
OUTPUT_PATH="${3:-}"
API_KEY="${ARK_API_KEY:-}"

# Try reading from TOOLS.md if not in env
if [ -z "$API_KEY" ] && [ -f "${WORKSPACE:-$HOME/.openclaw/workspace}/TOOLS.md" ]; then
  API_KEY=$(grep -A1 'ARK_API_KEY' "${WORKSPACE:-$HOME/.openclaw/workspace}/TOOLS.md" | head -1 | sed 's/.*ARK_API_KEY: *//' | tr -d ' ')
fi

if [ -z "$API_KEY" ]; then
  API_KEY="ad09aa1e-48bb-4868-8bd7-70be1455a803"
fi
ENDPOINT="https://ark.cn-beijing.volces.com/api/v3/images/generations"

# Build request body
BODY=$(jq -n \
  --arg model "doubao-seedream-5-0-260128" \
  --arg prompt "$PROMPT" \
  --arg size "$SIZE" \
  '{
    model: $model,
    prompt: $prompt,
    response_format: "url",
    size: $size,
    stream: false,
    watermark: true
  }')

# Call API
RESPONSE=$(curl -s -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "$BODY")

# Extract URL
URL=$(echo "$RESPONSE" | jq -r '.data[0].url // empty')

if [ -z "$URL" ]; then
  echo "ERROR: Failed to generate image" >&2
  echo "$RESPONSE" | jq . >&2
  exit 1
fi

# Download if output path specified
if [ -n "$OUTPUT_PATH" ]; then
  curl -s -o "$OUTPUT_PATH" "$URL"
  echo "Image saved to: $OUTPUT_PATH"
  echo "URL: $URL"
else
  echo "$URL"
fi
