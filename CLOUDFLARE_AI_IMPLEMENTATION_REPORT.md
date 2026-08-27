# Cloudflare Workers AI Implementation Report

## Executive Summary

Initial Kujo Cloudflare Workers AI package for the documented Cloudflare Workers AI OpenAI-compatible HTTP API, with a provider-qualified native client and pure AI SDK driver.

## Official API Evidence / Evidence Date

Official Cloudflare Workers AI documentation identifies account ID plus API token authentication, OpenAI-compatible chat and embeddings at `https://api.cloudflare.com/client/v4/accounts/{account_id}/ai/v1`, and native REST model execution at `/ai/run/{model}`. Evidence date: 2026-08-27. Sources: [OpenAI-compatible endpoints](https://developers.cloudflare.com/workers-ai/configuration/open-ai-compatibility/) and [REST API](https://developers.cloudflare.com/workers-ai/get-started/rest-api/).

## Protocol Classification

OPENAI-COMPATIBLE WITH PROVIDER EXTENSIONS. Cloudflare Workers AI provides chat-completions-compatible wire semantics with Cloudflare Workers AI model and inference metadata.

## Architecture / Native API Coverage

Native client: `src/cloudflare_ai.kujo`; AI SDK adapter: `src/provider.kujo`; root exports: `cloudflare_ai.kujo`. Chat, model listing, SSE parsing, tools, reasoning options, and usage are covered.

## Public Exports

`create_client`, `chat`, `client_chat`, `client_models`, `client_embeddings`, `embeddings`, `parse_stream`, `cloudflare_ai_provider`, `cloudflare_ai_driver`.

## Kujo Requirement / AI SDK Dependency

Kujo >= 1.0.2; `github:kujolang/ai-sdk@v1.1.0`.

## Authentication / Native Semantics / Streaming

Bearer `CLOUDFLARE_API_TOKEN` bound to `CLOUDFLARE_ACCOUNT_ID`, HTTPS enforcement, URL credential rejection, redaction, protected headers, and OpenAI-compatible SSE parsing. Workers bindings are not represented; this package uses remote REST APIs only.

## Tools / Structured Output / Reasoning / Multimodal / Embeddings

Tools, response format, reasoning, and provider-supported content fields remain provider-owned. Embeddings and multimodal model tasks are not claimed.

## Usage / Finish Reasons / Errors

Prompt/completion/total usage maps where supplied. Native error payloads and provider codes are retained subject to redaction.

## AI SDK Driver / Security / Tests

Pure descriptor/decoder hooks with no network I/O or policy bypass. Two deterministic offline files plus installed consumer smoke are included.

## Clean-Room Install / Installed Consumer Smoke

Passed with Kujo v1.0.2, including immutable Kennel add/install/reinstall/validate and installed consumer smoke with `KUJO_MODULE_PATH` unset.

## Live Validation

SKIPPED — credentials/environment unavailable.

## AI SDK Changes / Kujo Changes / Kennel Changes

None. Embeddings are exposed natively; the normalized AI SDK driver claims chat capabilities only because paired embedding hooks are not implemented.

## Contract Conformance / Limitations

See `CLOUDFLARE_PROVIDER_PACKAGE_CONFORMANCE.md`. Native gRPC SDK semantics, image/video generation endpoints, files, batch jobs, and realtime features are outside this initial HTTP package.
