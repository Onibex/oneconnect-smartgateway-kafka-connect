# Third-Party Notices

**Onibex OneConnect - Smart Gateway Kafka Connect**
Copyright (c) 2026 Onibex, LLC. All rights reserved.

This repository is source-available under [LICENSE.md](LICENSE.md) (PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0). That license covers only the files authored by Onibex. Third-party components keep their own licenses.

## Container base image

The [Dockerfile](Dockerfile) builds on `confluentinc/cp-kafka-connect-base:8.1.2`, published by Confluent, Inc. The base image is not part of this repository: it is downloaded from Docker Hub at build time. Its main components, with the licenses their packages declare:

| Component | Version | License |
|---|---|---|
| Apache Kafka and Kafka Connect (`confluent-kafka`) | 8.1.2 | Apache License 2.0 |
| Confluent Common and Confluent REST Utils | 8.1.2 | Apache License 2.0 |
| Confluent Schema Registry and serializers (`kafka-serde-tools`) | 8.1.2 | Confluent Community License; the client and Avro libraries under Apache License 2.0 |
| Confluent Hub client | 8.1.2 | Confluent License Agreement |
| Red Hat Universal Base Image 9 Minimal | 9 | Red Hat UBI End User License Agreement |

The full license texts ship inside the image, under `/usr/share/doc/` and `/licenses/`. See also:

- Confluent Community License: https://www.confluent.io/confluent-community-license
- Red Hat UBI End User License Agreement: https://www.redhat.com/en/about/red-hat-end-user-license-agreements#UBI

## Connectors

No connectors are distributed in this repository yet. Each connector is added in its own pull request, with its license files inside its folder under `plugins/onibex/`, and gets a row in this table:

| Connector | Version | Folder | License | Source |
|---|---|---|---|---|
