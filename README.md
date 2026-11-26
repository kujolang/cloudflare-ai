# Kujo Cloudflare Workers AI Provider

[![Version](https://img.shields.io/badge/version-0.1.1-black)](https://github.com/kujolang/cloudflare-ai/tree/v0.1.1)
[![License](https://img.shields.io/badge/license-MIT-lightgrey)](LICENSE)
[![built with Kujo](https://img.shields.io/badge/built%20with-Kujo-white.svg)](https://github.com/kujolang/kujo)

Account-scoped Cloudflare Workers AI REST support for Kujo. Current source requires Kujo 1.5.0 or newer.

## Install

```bash
kujo run /path/to/kennel/kennel.kujo \
  -- add github:kujolang/cloudflare-ai@v0.1.1 \
  --alias cloudflare_ai
kujo run /path/to/kennel/kennel.kujo -- install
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

The native layer provides non-streaming chat and embeddings through the
[Workers AI OpenAI-compatible API](https://developers.cloudflare.com/workers-ai/configuration/open-ai-compatibility/).
`client_models` uses the account's
[Workers AI model search API](https://developers.cloudflare.com/api/resources/ai/subresources/models/methods/list/)
and returns the Kujo HTTP result. A custom HTTPS compatibility endpoint uses its
`/models` route.

## AI SDK integration

`cloudflare_ai_provider({"model": "@cf/meta/llama-3.1-8b-instruct"})` supplies normalized chat. Use the AI SDK’s `chat_completion_stream` for streaming. The driver preserves tool calls, reasoning events, and usage supplied by the model.

## Authentication and security

Set `CLOUDFLARE_ACCOUNT_ID` and `CLOUDFLARE_API_TOKEN`. An explicit `base_url` selects a trusted HTTPS compatibility endpoint. Native requests disable redirects and redact the API token from error messages and bodies. The AI SDK driver protects its authorization and content type headers.

## Testing and documentation

```bash
bash scripts/release_quality_gate.sh
bash scripts/verify_installed_package.sh
```

The offline gate uses AI SDK v1.1.0 from `kennel_packages/ai-sdk` or an explicit `AI_SDK_ROOT`. The installed-package check fetches the pinned public tag and its dependency. See [docs/](docs/) for implementation and Contract v1 evidence.
