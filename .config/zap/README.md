# Zap Terminal — Local AI Setup with Ollama

## Overview

This is the configuration directory for [Zap](https://github.com/zerx-lab/zap) (formerly OpenWarp), a local-first fork of [Warp](https://github.com/warpdotdev/warp) terminal. Zap supports Bring-Your-Own-Provider (BYOP) AI, enabling fully local inference through Ollama without sending data to any cloud service.

## Prerequisites

- [Zap terminal](https://github.com/zerx-lab/zap) installed (v2026.06.21.1+)
- [Ollama](https://ollama.com) installed and running (`ollama serve`)

## Setup Summary

### 1. Install Ollama

```bash
curl -fsSL https://ollama.com/install | bash
```

### 2. Pull models (optional)

The Ollama instance is configured with cloud model support. Pull any local models you want:

```bash
ollama pull qwen2.5-coder:7b
ollama pull codellama:7b
```

### 3. Configure Zap provider

Edit `settings.toml` and add an Ollama provider entry:

```toml
[[agents.warp_agent.providers]]
id = "ollama-local"
name = "Local Ollama"
kind = "OpenAiCompatible"
api_type = "Ollama"
base_url = "http://localhost:11434/v1/"

[[agents.warp_agent.providers.models]]
name = "Model Display Name"
id = "model-id-from-ollama"
```

### 4. Available models

Check what models your Ollama instance exposes:

```bash
curl http://localhost:11434/api/tags
```

Or via the OpenAI-compatible endpoint:

```bash
curl http://localhost:11434/v1/models
```

### 5. Test connectivity

```bash
# Non-streaming
curl -X POST http://localhost:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "model-id", "messages": [{"role": "user", "content": "Hello"}]}'

# Streaming
curl -X POST http://localhost:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "model-id", "messages": [{"role": "user", "content": "Hello"}], "stream": true}'
```

## Current configuration

| Model Name              | Ollama ID                   | Type        |
|-------------------------|-----------------------------|-------------|
| Ministral 3 8B          | `ministral-3:8b-cloud`      | Cloud       |
| Qwen3.5 397B            | `qwen3.5:397b-cloud`        | Cloud       |
| DeepSeek V3.1 671B      | `deepseek-v3.1:671b-cloud`  | Cloud       |
| GPT-OSS 20B             | `gpt-oss:20b-cloud`         | Cloud       |
| GLM-5.1                 | `glm-5.1:cloud`             | Cloud       |
| Kimi-K2.5               | `kimi-k2.5:cloud`           | Cloud       |

> All current models are **cloud-proxied** through Ollama (suffix `-cloud`). To use fully local models, pull them into Ollama and update the model IDs in `settings.toml`.

## Switching models at runtime

Once Zap is running, use the model picker in the AI input footer (or Settings → AI → Model) to switch between configured models. The last-used model is persisted across sessions via `[agents.byop.last_used_model_id]`.

## Key differences from upstream Warp

- **No account or login required**
- **No cloud dependency** — AI routes through your local Ollama
- **BYOP** — any OpenAI-compatible, Anthropic, Gemini, DeepSeek, or Ollama endpoint
- **Privacy-first** — telemetry, cloud agent, and computer use disabled by default

## Troubleshooting

| Issue                          | Fix                                                       |
|--------------------------------|-----------------------------------------------------------|
| Ollama not reachable            | `ollama serve` — ensure it's running on port 11434         |
| Model not found                | Check `ollama list` and update model IDs in settings.toml |
| Streaming not working           | Verify Ollama version ≥ 0.30                              |
| Settings not applying          | Restart Zap after editing settings.toml                   |

## Resources

- [Zap GitHub](https://github.com/zerx-lab/zap)
- [Ollama Documentation](https://github.com/ollama/ollama/blob/main/docs/README.md)
- [Warp Documentation](https://docs.warp.dev)
