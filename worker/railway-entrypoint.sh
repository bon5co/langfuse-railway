#!/bin/sh
# Railway wrapper entrypoint for the Langfuse worker service.
# The worker decrypts the same records the web service encrypts, so it has to
# agree with it on ENCRYPTION_KEY. Booting with a different or example key
# produces decryption errors deep inside queue consumers rather than a failed
# deploy, so the check happens here instead.
set -eu

fail() {
    echo "langfuse-railway-worker: refusing to boot: $1" >&2
    exit 1
}

[ -n "${ENCRYPTION_KEY:-}" ] || fail "ENCRYPTION_KEY is empty"
case "$ENCRYPTION_KEY" in
    0000000000000000000000000000000000000000000000000000000000000000)
        fail "ENCRYPTION_KEY is the all-zero example value from the upstream docs"
        ;;
esac
[ "$(printf %s "$ENCRYPTION_KEY" | wc -c)" -eq 64 ] || fail "ENCRYPTION_KEY must be exactly 64 hex characters"
[ -n "${SALT:-}" ] || fail "SALT is empty"

echo "langfuse-railway-worker: config checks passed; handing over to the upstream entrypoint"
exec /usr/bin/dumb-init -- ./worker/entrypoint.sh "$@"
