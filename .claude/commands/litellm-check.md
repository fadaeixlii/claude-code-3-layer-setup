---
description: Validate LiteLLM proxy configuration and test model routing.
allowed-tools: [Bash, Read]
---

# LiteLLM Config Check

1. READ the LiteLLM config file (litellm_config.yaml or equivalent).
2. Validate:
   - All model entries have valid provider prefixes
   - API keys are referenced via environment variables (not hardcoded)
   - Cost-passthrough settings are correct (1:1,000,000 USD-to-token ratio)
   - Fallback models are configured
3. If the proxy is running, hit the /health endpoint and report status.
4. List all configured models with their providers and rate limits.
