# Kujo Cloudflare Workers AI Provider

Native Cloudflare Workers AI OpenAI-compatible chat client with Cloudflare Workers AI reasoning, tools, vision, and an AI SDK adapter.

```bash
kujo package-add github:kujolang/cloudflare-ai@v0.1.0
export CLOUDFLARE_ACCOUNT_ID=your-account-id
export CLOUDFLARE_API_TOKEN=your-api-token
```

```kujo
from cloudflare_ai import create_client, client_chat
c := create_client({})
r := client_chat(c, {"model":"@cf/meta/llama-3.1-8b-instruct","messages":[{"role":"user","content":"Hello"}]})
```

Native use preserves Cloudflare Workers AI response fields, reasoning controls, tools, and usage metadata. `cloudflare_ai_provider()` supplies normalized AI SDK chat and streaming semantics. Tests are offline and credential-free.
