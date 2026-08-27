# Kujo Cloudflare Workers AI Provider

[![Version](https://img.shields.io/badge/version-0.1.1-black)](https://github.com/kujolang/cloudflare-ai/releases/tag/v0.1.1)
[![License](https://img.shields.io/badge/license-MIT-lightgrey)](LICENSE)
[![built with Kujo](https://img.shields.io/badge/built%20with-Kujo-white.svg)](https://github.com/kujolang/kujo)

Account-scoped Cloudflare Workers AI REST support for Kujo.

## Install

```bash
kujo run /path/to/kennel/kennel.kujo \
  --interpreter \
  -- add github:kujolang/cloudflare-ai@v0.1.1 \
  --alias cloudflare_ai
kujo run /path/to/kennel/kennel.kujo --interpreter -- install
export CLOUDFLARE_ACCOUNT_ID=your-account-id
export CLOUDFLARE_API_TOKEN=your-api-token
```

## 30-second quick start

```kujo
from cloudflare_ai import create_client, client_chat

client := create_client({
    "account_id": env("CLOUDFLARE_ACCOUNT_ID")
})
request := {
    "model": "@cf/meta/llama-3.1-8b-instruct",
    "messages": [
        {
            "role": "user",
            "content": "Hello from Kujo!"
        }
    ]
}

result := client_chat(client, request)

print(result["data"]["choices"][0]["message"]["content"])
```

## Native API

The native layer preserves account-scoped Workers AI chat, embeddings, model paths, response fields, tools, reasoning, and usage. Workers bindings and `env.AI.run()` are not represented because Kujo uses remote REST execution.

## AI SDK integration

`cloudflare_ai_provider({"model": "@cf/meta/llama-3.1-8b-instruct"})` supplies normalized chat and streaming semantics through the compatible driver.

## Authentication and security

Set `CLOUDFLARE_ACCOUNT_ID` and `CLOUDFLARE_API_TOKEN`. Remote endpoints require HTTPS; account credentials are redacted and protected headers cannot be overridden.

## Testing and documentation

```bash
bash scripts/release_quality_gate.sh
bash scripts/verify_installed_package.sh
```

The default gate is deterministic and offline. See [docs/](docs/) for implementation and Contract v1 evidence.
