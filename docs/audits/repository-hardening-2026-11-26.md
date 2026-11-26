# Cloudflare Workers AI hardening, 2026-11-26

Reviewed baseline `3193948` across native inference and model search, the
compatible SDK driver, public exports, example, package metadata, and release
scripts. The provider API contract follows the published Cloudflare
[chat and embeddings documentation](https://developers.cloudflare.com/workers-ai/configuration/open-ai-compatibility/)
and [model search API](https://developers.cloudflare.com/api/resources/ai/subresources/models/methods/list/).

Native requests validate the account or configured HTTPS endpoint and API
token before calling the transport, disable redirects, and redact error
details. The default model search route uses the Cloudflare account endpoint.
Explicit HTTPS compatibility endpoints retain their `/models` route and the
method still returns a Kujo HTTP result. Chat and embeddings reject malformed
success bodies and report Cloudflare error envelopes.

The SDK driver retains tool-turn metadata and model controls. Its shared SSE
parser accepts body-only streams, CRLF, segmented chunks, and multiline data.
The SDK normalizer reconstructs fragmented tools and preserves terminal usage,
finish reasons, and raw reasoning events. SDK Core was outside this
repository's change set.

The five new regression cases fail on the baseline. All ten tests pass with
published Kujo 1.5.0 and local 1.10.0 using pinned AI SDK v1.1.0, and with
current SDK `d69c472` on 1.10.0. The pinned SDK's raw stream fixture fails
on Kujo 1.2.0 and 1.4.0, so the current package minimum is 1.5.0. Module and
shell checks pass. A fresh Kennel v0.1.1 tag install, reinstall, manifest
validation, and outside-source smoke pass. The candidate source archive
passes its public export fixture and produces identical missing-token output
in the VM and interpreter. No live inference or release publication was used.
