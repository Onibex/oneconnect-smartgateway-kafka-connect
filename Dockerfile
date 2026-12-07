# Recipe of onibexenjoy/onibex-custom-sink-kafka-connectors:2.0.2
# (Onibex OneConnect Smart Gateway - Kafka Connect). See README.md.
#
# Build from the repository root, with the connectors under plugins/onibex/:
#   docker build --pull -t local/onibex-custom-sink-kafka-connectors:dev .

# Kafka Connect image with pre-baked plugins
# Base matches your compose image
FROM confluentinc/cp-kafka-connect-base:8.1.2

USER root

# Where we will place custom plugins (matches your CONNECT_PLUGIN_PATH)
ENV ONIBEX_PLUGIN_DIR=/usr/share/onibex/plugins
ENV CONNECT_PLUGIN_PATH=/usr/share/onibex/plugins,/usr/share/confluent-hub-components,/usr/share/java

# Create plugin dir and set safe permissions
RUN mkdir -p "${ONIBEX_PLUGIN_DIR}" \
  && chown -R appuser:appuser "${ONIBEX_PLUGIN_DIR}" \
  && chmod -R 755 "${ONIBEX_PLUGIN_DIR}"

# ---- Option A (recommended): bake plugins from local folder into the image ----
# Expect your build context to include: ./plugins/...
# Each plugin should be in its own subfolder:
# plugins/
#   my-connector/
#     *.jar (and any deps)
COPY --chown=appuser:appuser plugins/ "${ONIBEX_PLUGIN_DIR}/"

# ---- Option B (optional): install plugins from Confluent Hub at build time ----
# Uncomment and set versions if you need it.
#RUN confluent-hub install --no-prompt debezium/debezium-connector-postgresql:2.6.1 \
#  && confluent-hub install --no-prompt confluentinc/kafka-connect-jdbc:10.8.0

# Basic sanity check: show plugin directory contents at build time
RUN echo "Plugins in ${ONIBEX_PLUGIN_DIR}:" && ls -la "${ONIBEX_PLUGIN_DIR}" || true

USER appuser

# Keep the image behavior the same as base (the base entrypoint/cmd remains)
# No ENTRYPOINT override needed.