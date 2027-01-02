#!/bin/bash
set -euo pipefail
IMAGE=ghcr.io/phanipotnuru/chatbotapp:phase3
GROQ_API_KEY=$(aws ssm get-parameter --region ap-southeast-2 \
  --name /chatbotapp/GROQ_API_KEY --with-decryption \
  --query Parameter.Value --output text)
GROQ_MODEL=openai/gpt-oss-20b
export GROQ_API_KEY GROQ_MODEL
docker pull "$IMAGE"
docker rm -f chatbotapp 2>/dev/null || true
docker run -d --name chatbotapp \
  -p 8501:8501 \
  -e GROQ_API_KEY -e GROQ_MODEL \
  --restart unless-stopped \
  --memory 512m --cpus 1 \
  --log-opt max-size=10m --log-opt max-file=3 \
  --read-only \
  --tmpfs /tmp:size=64m,mode=1777 \
  --tmpfs /home/appuser/.streamlit:size=1m,mode=1777 \
  "$IMAGE"
