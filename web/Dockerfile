# Langfuse web (UI + API) for Railway.
#
# Everything baked here is a literal, and a literal cannot be a Railway template
# variable: templateGenerate keeps a variable's default only when it is a Railway
# expression, so a literal default publishes as a blank REQUIRED field on the
# deploy form. Baking them keeps the form to the handful of values that genuinely
# belong to the deployer.
FROM langfuse/langfuse:4.19.0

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
    TELEMETRY_ENABLED=false \
    AUTH_DISABLE_SIGNUP=true \
    LANGFUSE_INIT_ORG_ID=default \
    LANGFUSE_INIT_ORG_NAME=Default \
    LANGFUSE_INIT_PROJECT_ID=default \
    LANGFUSE_INIT_PROJECT_NAME=Default \
    LANGFUSE_INIT_USER_NAME=Admin

USER nextjs
ENTRYPOINT ["/usr/local/bin/railway-entrypoint.sh"]
