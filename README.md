# Onibex OneConnect — Smart Gateway Kafka Connect

Container image recipe for the Kafka Connect workers of **Onibex OneConnect Smart Gateway**: Confluent's Kafka Connect base image with Onibex's sink connectors pre-installed. Smart Gateway streams SAP data into Apache Kafka; these Kafka Connect workers deliver it from Kafka topics to the target platforms, such as data warehouses, lakehouses, databases, object storage and HTTP endpoints.

## The image

| | |
|---|---|
| Image | `onibexenjoy/onibex-custom-sink-kafka-connectors`, a private Docker Hub repository used by OneConnect deployments |
| Version | `2.0.2`, the version used by the OneConnect Helm chart |
| Base image | `confluentinc/cp-kafka-connect-base:8.1.2` |
| Connector folder | `/usr/share/onibex/plugins` (`ONIBEX_PLUGIN_DIR`), included in `CONNECT_PLUGIN_PATH` |
| User, entrypoint and health check | Those of the base image (`appuser`, `/etc/confluent/docker/run`) |

In OneConnect, the [builder service](https://github.com/Onibex/oneconnect-smartgateway-builder) deploys a Kafka Connect cluster from this image for each SAP Link on Kubernetes. The tag comes from `DOCKER_IMAGE_VERSION_KAFKACONNECT` in the [OneConnect Helm chart](https://github.com/Onibex/oneconnect-deployment). Users set it up from the Smart Gateway UI: see [Configuring Kafka Connect](https://github.com/Onibex/oneconnect-docs/blob/main/Smart_Gateway/Using_the_Smart_Gateway/04-Configure_Kafka_Connect.md).

## Repository status

This repository is the public reference for the published image. Today it holds the build recipe, an example deployment and the license documents. **Connectors are added one at a time**, each in its own pull request with its own license files (see [plugins/README.md](plugins/README.md)). Some connectors that ship in the published image are not distributed in this repository.

For the connectors available in OneConnect, see [OneConnect Premium Kafka Connectors](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/04-Premium_Connectors.md).

## Build

Put the connectors under `plugins/onibex/<connector>/` (layout in [plugins/README.md](plugins/README.md)) and build from the repository root:

```bash
docker build --pull -t local/onibex-custom-sink-kafka-connectors:dev .
```

The [Dockerfile](Dockerfile) copies `plugins/` into `/usr/share/onibex/plugins/` and keeps the behavior of the base image.

## Run (example)

[docker-compose.yml](docker-compose.yml) runs one worker against a Kafka cluster on Confluent Cloud (SASL_SSL), with its values in a `.env` file:

```bash
cp .env.example .env    # fill in the values; never commit .env
docker compose up -d
curl http://localhost:8083/connector-plugins
```

The Kafka Connect REST API has no authentication. The example publishes it only on `localhost`; to expose it, put an authenticating proxy in front of it.

## Configuration

The image is configured like Confluent's Kafka Connect image: every `CONNECT_<PROPERTY>` environment variable becomes a worker property. For example, `CONNECT_BOOTSTRAP_SERVERS` sets `bootstrap.servers` and `CONNECT_GROUP_ID` sets `group.id`. See Confluent's [Docker configuration reference](https://docs.confluent.io/platform/current/installation/docker/config-reference.html).

## Documentation

- [OneConnect documentation hub](https://github.com/Onibex/oneconnect-docs)
- [Smart Gateway](https://github.com/Onibex/oneconnect-docs/blob/main/Smart_Gateway/README.md)
- [Configuring Kafka Connect](https://github.com/Onibex/oneconnect-docs/blob/main/Smart_Gateway/Using_the_Smart_Gateway/04-Configure_Kafka_Connect.md)
- [Creating connectors](https://github.com/Onibex/oneconnect-docs/blob/main/Smart_Gateway/Using_the_Smart_Gateway/05-Creating_Connectors.md)
- [OneConnect Premium Kafka Connectors](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/04-Premium_Connectors.md)
- [Troubleshooting Kafka connectivity](https://github.com/Onibex/oneconnect-docs/blob/main/Troubleshooting/04-Kafka_Connectivity.md)
- [Deploying OneConnect (Helm charts)](https://github.com/Onibex/oneconnect-deployment)

## Powered by Apache Kafka

Built on **[Apache Kafka](https://kafka.apache.org)** Connect, using Confluent's Kafka Connect base image. Apache Kafka is a trademark of the Apache Software Foundation; Confluent is a trademark of Confluent, Inc.; SAP is a trademark of SAP SE. Onibex is independent and not affiliated with them. See [NOTICE](NOTICE).

## License

The files authored by Onibex are source-available under [LICENSE.md](LICENSE.md): dual **PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0**. Read, study and evaluate freely; **commercial or production use requires a commercial license** (see [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md) · `contact@onibex.com`).

This repository combines licenses by folder. The container base image and each third-party connector under `plugins/onibex/` keep their own licenses, with the license files inside the connector's folder. The PolyForm terms do not apply to them. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

© 2026 Onibex, LLC — https://onibex.com
