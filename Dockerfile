FROM n8nio/n8n:2.26.8

USER root

# === Memoria: Plan Starter Render ($7/mes) = 512 MB RAM garantizados ===
# Limitamos V8 a 400 MB, dejando ~112 MB para OS + overhead del container
ENV NODE_OPTIONS="--max-old-space-size=400"

# === Reducción de consumo de RAM ===
ENV N8N_DIAGNOSTICS_ENABLED=false
ENV N8N_RUNNERS_ENABLED=false
ENV N8N_METRICS=false
ENV N8N_PERSONALIZATION_ENABLED=false

# === Pruning automático de ejecuciones (7 días) ===
ENV EXECUTIONS_DATA_PRUNE=true
ENV EXECUTIONS_DATA_MAX_AGE=168

# === Puerto para Render ===
ENV N8N_PORT=10000

USER node

EXPOSE 10000