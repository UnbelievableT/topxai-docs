#!/bin/sh
# Three endpoints, one key. Replace sk-... with a key from https://api.topxai.xyz/keys
KEY="sk-..."

# OpenAI-style Chat Completions (every TopxAI text model)
curl https://api.topxai.xyz/v1/chat/completions \
  -H "Authorization: Bearer $KEY" -H "Content-Type: application/json" \
  -d '{"model":"topx-arc","messages":[{"role":"user","content":"Say hello in one sentence."}]}'

# Anthropic-style Messages (every TopxAI text model)
curl https://api.topxai.xyz/v1/messages \
  -H "x-api-key: $KEY" -H "anthropic-version: 2023-06-01" -H "Content-Type: application/json" \
  -d '{"model":"topx-arc","max_tokens":256,"messages":[{"role":"user","content":"Say hello in one sentence."}]}'

# Image generation (topx-image-fast), billed per image by size
curl https://api.topxai.xyz/v1/images/generations \
  -H "Authorization: Bearer $KEY" -H "Content-Type: application/json" \
  -d '{"model":"topx-image-fast","prompt":"a lighthouse at dusk, oil painting","size":"1024x1024"}'
