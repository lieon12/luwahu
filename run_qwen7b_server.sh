#!/usr/bin/env bash
set -e

MODEL="/workspaces/luwahu/models/qwen-coder-7b/qwen2.5-coder-7b-instruct-q4_k_m.gguf"

if [ ! -f "$MODEL" ]; then
  echo "Model tidak ditemukan: $MODEL"
  exit 1
fi

python -m llama_cpp.server \
  --model "$MODEL" \
  --model_alias qwen2.5-coder-7b \
  --host 0.0.0.0 \
  --port 8000 \
  --n_ctx 2048 \
  --n_batch 64 \
  --n_threads 2
