# langfuse-railway

Wrapper images behind the Railway template for [Langfuse](https://langfuse.com) —
open-source LLM observability (traces, evals, prompt management, cost analytics).

Two images, both thin layers over the official upstream builds:

| image | base | role |
| --- | --- | --- |
| `ghcr.io/bon5co/langfuse-railway:4.19.0` | `langfuse/langfuse:4.19.0` | web UI + public API |
| `ghcr.io/bon5co/langfuse-railway-worker:4.19.0` | `langfuse/langfuse-worker:4.19.0` | ingestion queue consumer |

They exist for two reasons.

**Literals cannot be template variables.** Railway's `templateGenerate` keeps a
variable's default only when it is a Railway expression, so a literal default
publishes as a blank *required* field on the deploy form. Baking the ~14 fixed
values (bucket name, path-style flag, prefixes, ClickHouse user, telemetry off,
signup closed) keeps the form down to the values that genuinely belong to the
deployer.

**Upstream boots no matter how badly it is configured.** The wrapper entrypoints
fail the deploy instead, when:

* `ENCRYPTION_KEY` is empty, not 64 hex characters, or the all-zero value from
  the upstream docs — that key encrypts every stored LLM provider API key and
  integration secret;
* `NEXTAUTH_SECRET` or `SALT` is empty;
* the seeded admin email/password is empty or shorter than 8 characters, which
  would otherwise leave the instance claimable by the first visitor.

Everything else is upstream's own entrypoint, called unchanged.
