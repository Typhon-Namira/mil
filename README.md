# mil

Workspace for the virtual try-on project.

## WearAct source

The complete WearAct source is vendored directly in `third_party/WearAct`.
It is copied from upstream commit `a66095ecdbc322cd8526295cbc9ad4a220c0ad63`.

- Upstream: https://github.com/TaobaoTmall-AlgorithmProducts/WearAct
- WearAct checkpoint: https://huggingface.co/TaobaoTmall-AlgorithmProducts/WearAct-480p
- Required Wan2.2 base components: https://huggingface.co/Wan-AI/Wan2.2-TI2V-5B

No Git submodule initialization is required. Model weights and checkpoints
are intentionally excluded from Git and must be downloaded on the AWS EC2
instance.

## Prepare on AWS EC2

Use a CUDA-enabled Ubuntu EC2 instance with an NVIDIA GPU and sufficient
EBS storage. Confirm `nvidia-smi` works, then run:

```bash
chmod +x scripts/setup_wearact_ec2.sh
./scripts/setup_wearact_ec2.sh
```

The script creates `.venv-wearact`, installs PyTorch (CUDA 12.4) and
WearAct requirements, then downloads the required model files into
`third_party/WearAct/weights/` on EC2.

## Run the official example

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

## License

WearAct source and WearAct-480p checkpoint are published under
**CC BY-NC-ND 4.0**. This setup is for non-commercial evaluation.
Commercial use requires separate permission from the rights holder.
See the upstream LICENSE and model card.
