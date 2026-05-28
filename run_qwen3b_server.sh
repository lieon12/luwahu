#!/usr/bin/env bash

MODEL=$(find models -name "*.gguf" | head -n 1)

if [ -z "$MODEL" ]; then
  echo "Model GGUF tidak ditemukan."
  echo "Jalankan dulu: ./download_model.sh"
  exit 1
fi

echo "Menjalankan OTAK Qwen Coder 3B:"
echo "$MODEL"

python -m llama_cpp.server \
  --model "$MODEL" \
  --host 0.0.0.0 \
  --port 8000 \
  --n_ctx 4096 \
  --n_batch 256 \
  --n_threads 2
