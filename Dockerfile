FROM n8nio/n8n:2.26.8

USER root

# === Anti-OOM: Limitar heap V8 a 384 MB (Render Free = 512 MB) ===
ENV NODE_OPTIONS="--max-old-space-size=384"

# === Reducción de consumo de RAM ===
ENV N8N_DIAGNOSTICS_ENABLED=false
ENV N8N_RUNNERS_ENABLED=false
ENV N8N_METRICS=false
ENV N8N_PERSONALIZATION_ENABLED=false

# === Pruning automático de ejecuciones ===
ENV EXECUTIONS_DATA_PRUNE=true
ENV EXECUTIONS_DATA_MAX_AGE=168

# === Puerto para Render ===
ENV N8N_PORT=10000

USER node

EXPOSE 10000