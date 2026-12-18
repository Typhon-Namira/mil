# WearAct integration notes

## Upstream snapshot

- Repository: https://github.com/TaobaoTmall-AlgorithmProducts/WearAct
- Commit pinned in this workspace: `a66095ecdbc322cd8526295cbc9ad4a220c0ad63`
- Model checkpoint: https://huggingface.co/TaobaoTmall-AlgorithmProducts/WearAct-480p
- Backbone components: https://huggingface.co/Wan-AI/Wan2.2-TI2V-5B

The upstream source is preserved as a Git submodule rather than copied file by
file. This keeps the complete upstream tree, its history, assets, examples,
scripts, configuration and license intact, while avoiding a forked or
partially reconstructed copy.

## Download requirements

Use the official script inside `third_party/WearAct`:

```bash
python scripts/download_weights.py \
  --hub hf \
  --base-repo Wan-AI/Wan2.2-TI2V-5B \
  --model-repo TaobaoTmall-AlgorithmProducts/WearAct-480p \
  --output ./weights
```

The official script downloads the WearAct checkpoint and the required Wan2.2
components. Do not put these multi-gigabyte binary weights in Git.

## License

WearAct source and checkpoint: CC BY-NC-ND 4.0 (non-commercial use only;
no distribution of adapted material under this license). Commercial use
requires separate authorization. See the upstream `LICENSE` file and model
card for the authoritative terms.
