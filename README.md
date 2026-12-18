# mil

Workspace for the virtual try-on project.

## WearAct source

The complete official WearAct source is pinned as a Git submodule at
`third_party/WearAct`.

- Upstream: https://github.com/TaobaoTmall-AlgorithmProducts/WearAct
- Pinned upstream commit: `a66095ecdbc322cd8526295cbc9ad4a220c0ad63`
- WearAct checkpoint: https://huggingface.co/TaobaoTmall-AlgorithmProducts/WearAct-480p
- Required Wan2.2 base components: https://huggingface.co/Wan-AI/Wan2.2-TI2V-5B

### Clone the complete source

Always clone with submodules enabled:

```bash
git clone --recurse-submodules https://github.com/Typhon-Namira/mil.git
cd mil
```

If `mil` was cloned without submodules:

```bash
git submodule update --init --recursive
```

The WearAct source is included through the pinned submodule; the model
checkpoints are intentionally **not** stored in this Git repository.

### Prepare WearAct on AWS EC2

Use a CUDA-enabled Ubuntu EC2 instance with an NVIDIA GPU and enough EBS
storage for the model files and runtime cache. Confirm that `nvidia-smi`
works, then run:

```bash
chmod +x scripts/setup_wearact_ec2.sh
./scripts/setup_wearact_ec2.sh
```

The script creates `.venv-wearact`, installs PyTorch (CUDA 12.4) and the
official WearAct requirements, and downloads the required model files directly
onto that EC2 instance under:

```
third_party/WearAct/weights/
├── Wan2.2-TI2V-5B/
└── WearAct-480p/
```

The downloaded WearAct checkpoint is approximately 9.31 GiB; the required
Wan2.2 VAE, UMT5 text encoder and tokenizer files are also downloaded.
The full Wan2.2 base DiT shards are not required by the official WearAct
download instructions.

### Run the official example

After setup:

```bash
source .venv-wearact/bin/activate
cd third_party/WearAct

python inference/main.py \
  --model-path ./weights/Wan2.2-TI2V-5B \
  --checkpoint ./weights/WearAct-480p/model.safetensors \
  --input-video ./assets/examples/dance_01/input.mp4 \
  --reference-image ./assets/examples/dance_01/reference.png \
  --prompt "$(cat ./assets/examples/dance_01/prompt.txt)" \
  --output-video ./outputs/dance_01.mp4 \
  --save-compare-video ./outputs/dance_01_compare.mp4
```

### License

WearAct source and WearAct-480p checkpoint are published under
**CC BY-NC-ND 4.0**. This repository setup is for non-commercial evaluation.
Commercial use requires separate permission from the rights holder.
Review the upstream LICENSE and model card before use.


<!-- Trigger repository automation -->

<!-- Retry vendoring with latest branch head -->

<!-- Retry vendoring after fixing gitlink removal -->

<!-- Trigger final vendoring run -->
