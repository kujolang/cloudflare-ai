# Native transport limits

Native calls now require a positive finite timeout and pass an 8 MiB response limit to the HTTP transport. Custom transports are checked against the same buffered text limit before parsing or returning data. Successful response envelopes and model options are unchanged.

The offline release gate passed before and after the change. New fixture coverage checks that invalid timeouts skip the transport and that non-text responses fail with a bounded diagnostic.

The driver gate used AI SDK revision f3126dded28102f40d0ddecd50a559105c66f905, as pinned in the package manifest.
