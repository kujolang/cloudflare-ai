# Server-sent event framing performance

Starting revision `2bf1f8ebdab271167f4405a0f4b0b478d3ca3aff`.

The parser extracts the data from ordinary single-line events directly. Multiline blocks still use the line-by-line parser, and streams with carriage returns still get newline normalization.

Seven alternating runs on Intel macOS with Kujo 1.10.0 parsed 6,000 synthetic UTF-8 events. Median time fell from 233.63 ms to 187.36 ms (19.8%). Both versions produced the same events and handled multiline CRLF input, empty data, comments and malformed data equivalently.

The credential-free release gate, `bash scripts/release_quality_gate.sh`, passed before and after the change with the same AI SDK source checkout.
