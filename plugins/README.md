# plugins/

The [Dockerfile](../Dockerfile) copies this folder into the image at
`/usr/share/onibex/plugins/` (`ONIBEX_PLUGIN_DIR`), which is on Kafka Connect's
`plugin.path`. This README is excluded from the image by `.dockerignore`.

## Layout

One folder per connector under `plugins/onibex/`, exactly as the connector is
distributed:

```
plugins/onibex/<connector>-<version>/
  manifest.json      Confluent Hub component manifest
  lib/*.jar          the connector and its dependencies
  doc/               README, LICENSE and NOTICE of the connector
```

## Adding a connector

Connectors are added to this repository one at a time, each in its own pull
request, together with:

- its license files inside its folder (`doc/LICENSE`, and `doc/NOTICE` if it has one);
- a row in [THIRD-PARTY-NOTICES.md](../THIRD-PARTY-NOTICES.md), for third-party connectors.

Third-party connectors keep their own licenses. The Onibex license
([LICENSE.md](../LICENSE.md)) does not apply to them.

Some connectors in the published image are not distributed in this repository;
they are listed in [.gitignore](../.gitignore).
