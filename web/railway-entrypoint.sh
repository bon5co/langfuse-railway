#!/bin/sh
# Railway wrapper entrypoint for the Langfuse web service.
#
# Upstream boots regardless of how its secrets are configured, which on a public
# URL turns two configuration mistakes into silent, permanent damage:
#   * an unset (or example) ENCRYPTION_KEY leaves every stored LLM provider
#     API key encrypted with a value that is public knowledge;
#   * an unset admin password leaves the instance claimable by the first
#     stranger who opens the URL.
# Both are cheap to detect and impossible to repair after the fact, so this
# wrapper fails the deploy instead of serving a broken instance.
set -eu

fail() {
    echo "langfuse-railway: refusing to boot: $1" >&2
    exit 1
}

[ -n "${ENCRYPTION_KEY:-}" ] || fail "ENCRYPTION_KEY is empty"
case "$ENCRYPTION_KEY" in
    0000000000000000000000000000000000000000000000000000000000000000)
        fail "ENCRYPTION_KEY is the all-zero example value from the upstream docs"
        ;;
esac
[ "$(printf %s "$ENCRYPTION_KEY" | wc -c)" -eq 64 ] || fail "ENCRYPTION_KEY must be exactly 64 hex characters"

[ -n "${NEXTAUTH_SECRET:-}" ] || fail "NEXTAUTH_SECRET is empty"
[ -n "${SALT:-}" ] || fail "SALT is empty"
[ -n "${LANGFUSE_INIT_USER_EMAIL:-}" ] || fail "LANGFUSE_INIT_USER_EMAIL is empty"
[ -n "${LANGFUSE_INIT_USER_PASSWORD:-}" ] || fail "LANGFUSE_INIT_USER_PASSWORD is empty"
[ "$(printf %s "$LANGFUSE_INIT_USER_PASSWORD" | wc -c)" -ge 8 ] || fail "LANGFUSE_INIT_USER_PASSWORD must be at least 8 characters"

echo "langfuse-railway: config checks passed; handing over to the upstream entrypoint"
exec /usr/bin/dumb-init -- ./web/entrypoint.sh "$@"
