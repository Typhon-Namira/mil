#!/usr/bin/env bash
set -euo pipefail

# Run this script on a CUDA-enabled Ubuntu AWS EC2 instance.
# It clones/initializes the pinned WearAct source, creates an isolated Python
# environment, installs dependencies, then downloads model weights onto EC2.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WEARACT_DIR="$ROOT_DIR/third_party/WearAct"
ENV_DIR="$ROOT_DIR/.venv-wearact"

if ! command -v nvidia-smi >/dev/null 2>&1; then
  echo "ERROR: NVIDIA driver/GPU not detected. Use a GPU EC2 instance and install its NVIDIA driver first." >&2
  exit 1
fi

nvidia-smi

if ! command -v git >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y git
fi

if [ ! -f "$WEARACT_DIR/requirements.txt" ]; then
  git -C "$ROOT_DIR" submodule update --init --recursive
fi

if [ ! -f "$WEARACT_DIR/requirements.txt" ]; then
  echo "ERROR: WearAct source was not found at $WEARACT_DIR" >&2
  exit 1
fi

if ! command -v python3.11 >/dev/null 2>&1; then
  echo "ERROR: Python 3.11 is required. Install Python 3.11 on this Ubuntu image, then rerun." >&2
  exit 1
fi

AVAILABLE_GB="$(df -BG "$ROOT_DIR" | awk 'NR==2 {gsub(/G/,"",$4); print $4}')"
if [ "${AVAILABLE_GB:-0}" -lt 60 ]; then
  echo "WARNING: Less than 60 GB free on the filesystem containing $ROOT_DIR. Model components and caches need substantial disk space."
fi

python3.11 -m venv "$ENV_DIR"
source "$ENV_DIR/bin/activate"

python -m pip install --upgrade pip
python -m pip install torch torchvision --index-url https://download.pytorch.org/whl/cu124
python -m pip install -r "$WEARACT_DIR/requirements.txt"

cd "$WEARACT_DIR"
python scripts/download_weights.py \
  --hub hf \
  --base-repo Wan-AI/Wan2.2-TI2V-5B \
  --model-repo TaobaoTmall-AlgorithmProducts/WearAct-480p \
  --output ./weights

echo
echo "WearAct environment and model weights are ready on this EC2 instance."
echo "Activate with: source $ENV_DIR/bin/activate"
echo "Source directory: $WEARACT_DIR"
