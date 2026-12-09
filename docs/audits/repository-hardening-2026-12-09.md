# cloudflare-ai repository hardening

Reviewed `main` at `9631e233ebefaa54bc626e7409f98c1594b6cf19`. Verified code commit is `0bc029f2fc6095908c34726140b171bb16601e4d`. This Kujo package provides account-scoped chat, embeddings, and model discovery. Tests use Kujo 1.10.0 and deterministic injected transport. Where the provider release script runs driver tests, they resolve imports from the AI SDK source at `f3126dded28102f40d0ddecd50a559105c66f905`.

| ID | Priority | Area | Finding and evidence | Status |
| --- | --- | --- | --- | --- |
| HTTP-01 | P2 | Native transport and failure semantics | `src/cloudflare_ai.kujo` did not reject every invalid HTTP status before treating the value as a provider response. Injected fixtures failed the new assertion on the audit base. The native boundary now rejects values outside the integer range 100–599 through its existing error shapes. | Fixed |

The release script covers native request construction and response decoding. The source review for this finding traced public exports, the injected and default transport boundaries, and valid HTTP error handling. This package does not own agent context, persistence, queues, or concurrency. The change adds no I/O, dependencies, or public options. Legitimate HTTP statuses, wire payloads, request authentication, exports, and formats are preserved. Performance was not benchmarked for this error-path correction. No downstream change or live service verification was required.

| Command | Before | After |
| --- | --- | --- |
| `KUJO_MODULE_PATH=<AI SDK checkout> bash scripts/release_quality_gate.sh` | 10 tests passed | 11 tests passed |
| `kujo test-run -v tests/native_tests.kujo` with regression added | New assertion failed | Passed as part of release gate |
| `git diff --check` | Clean checkout | Passed |

## Native transport result verification

Reviewed this boundary on `main` at `56a53dd1bcc05d08b33aa5cd6d9f769459a49bcc`. When a native transport returned a plain dictionary, the Result match did not handle that value. The public method returned no usable failure envelope and the fixture failed when it tried to read the result. The request boundary now checks for a Result before matching and uses its established failure shape.

The added test failed with an invalid index operation before the change. The offline release gate passed 12 tests afterward on Kujo 1.10.0 with the SDK source at the manifest pin. `git diff --check` passed. No live calls or performance measurements were needed for this error-path correction.
