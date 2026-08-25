# Langfuse worker (ingestion queue consumer) for Railway.
# Same literal-baking rationale as web/Dockerfile; the worker publishes no
# deploy-form variables of its own.
FROM langfuse/langfuse-worker:4.19.0

USER root
COPY railway-entrypoint.sh /usr/local/bin/railway-entrypoint.sh
RUN chmod +x /usr/local/bin/railway-entrypoint.sh

ENV CLICKHOUSE_USER=default \
    CLICKHOUSE_CLUSTER_ENABLED=false \
    LANGFUSE_S3_EVENT_UPLOAD_BUCKET=langfuse \
    LANGFUSE_S3_EVENT_UPLOAD_REGION=auto \
    LANGFUSE_S3_EVENT_UPLOAD_FORCE_PATH_STYLE=true \
    LANGFUSE_S3_EVENT_UPLOAD_PREFIX=events/ \
    LANGFUSE_S3_MEDIA_UPLOAD_BUCKET=langfuse \
    LANGFUSE_S3_MEDIA_UPLOAD_REGION=auto \
    LANGFUSE_S3_MEDIA_UPLOAD_FORCE_PATH_STYLE=true \
    LANGFUSE_S3_MEDIA_UPLOAD_PREFIX=media/ \
    TELEMETRY_ENABLED=false

USER expressjs
ENTRYPOINT ["/usr/local/bin/railway-entrypoint.sh"]
