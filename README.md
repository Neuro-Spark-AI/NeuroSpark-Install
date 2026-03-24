# NeuroSpark Install

Public GitHub Pages host for the NeuroSpark installer.

After GitHub Pages is enabled for this repository, customers can install with:

```bash
curl -fsSL https://neuro-spark-ai.github.io/NeuroSpark-Install/install.sh | bash
```

Then they only need to set their API key:

```bash
export OPENAI_API_KEY="your-neurospark-api-key"
neurospark-coder --model neurospark/GLM5-FP8
```
