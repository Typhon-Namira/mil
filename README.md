# mil

Workspace for the virtual try-on project.

## WearAct source

The complete upstream WearAct repository is included as a pinned Git submodule at
`third_party/WearAct`.

- Upstream: https://github.com/TaobaoTmall-AlgorithmProducts/WearAct
- Pinned upstream commit: `a66095ecdbc322cd8526295cbc9ad4a220c0ad63`
- Model: https://huggingface.co/TaobaoTmall-AlgorithmProducts/WearAct-480p
- Base model: https://huggingface.co/Wan-AI/Wan2.2-TI2V-5B

### Clone this repository with the full WearAct source

```bash
git clone --recurse-submodules https://github.com/Typhon-Namira/mil.git
cd mil
```

If you already cloned `mil` without submodules:

```bash
git submodule update --init --recursive
```

### Install and download model weights

Run from the WearAct directory:

```bash
cd third_party/WearAct
conda create -n wearact python=3.11 -y
conda activate wearact
pip install torch torchvision --index-url https://download.pytorch.org/whl/cu124
pip install -r requirements.txt
python scripts/download_weights.py \
  --hub hf \
  --base-repo Wan-AI/Wan2.2-TI2V-5B \
  --model-repo TaobaoTmall-AlgorithmProducts/WearAct-480p \
  --output ./weights
```

The official downloader retrieves the required Wan2.2 base components (VAE,
UMT5 text encoder and tokenizer assets) and the WearAct-480p checkpoint.
The large weights are intentionally excluded from Git and are stored locally
under `third_party/WearAct/weights/`.

### License notice

WearAct source and WearAct-480p checkpoint are published under
**CC BY-NC-ND 4.0**. This setup is for non-commercial evaluation only.
Do not use commercially or distribute modified versions without separate
permission from the rights holder. The Wan2.2 base model has its own license;
review each component's terms independently.

This repository links to the upstream source; it does not claim ownership of
WearAct or its model weights.
