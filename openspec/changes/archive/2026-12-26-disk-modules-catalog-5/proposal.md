## Why

Catalog 5 gives each copy of a stateful workload its own disk. The owner decided on 2026-12-26 to
move all modules now. These eight modules have a `ReadWriteOnce` claim on a StatefulSet.

## What Changes

Release class for each module: `feat!:`. The path major of each of the eight moves from 1 to 2.

- `fileflows/`, `jellyfin/`, `jellystat/`, `jellyswarrm/`, `radarr/`, `sabnzbd/`, `seerr/`,
  `sonarr/`: catalog 5.0.0, imports at `v1beta2`, path `@v2`, version 2.0.0, `DEPLOYMENT_NOTES.md`
  and `README.md`. **BREAKING**: a `pvc` disk of a StatefulSet gets another claim, and the
  operator must move it.
- Guides: two catalog majors, and how a module moves.

No `#config` field and no default changes.

## Before / After

**Before**

```cue
res "opmodel.dev/catalogs/opm/resources/v1beta1"
deps: "opmodel.dev/catalogs/opm@v4": v: "v4.9.0"
module: "jacero.se/modules/<name>@v1"
```

**After**

```cue
res "opmodel.dev/catalogs/opm/resources/v1beta2"
deps: "opmodel.dev/catalogs/opm@v5": v: "v5.0.0"
module: "jacero.se/modules/<name>@v2"
```

The rendered claim `<instance>-<component>-<volume>` goes away. The StatefulSet gets a claim
template, and the claim is `<volume>-<instance>-<component>-0`. A Deployment keeps its claims.

## Catalog contract

`opmodel.dev/core@v1` 1.2.0, not moved. `opmodel.dev/catalogs/opm@v5` 5.0.0.

## Impact

The eight module directories and the guides. An operator needs the opm CLI and the controller
1.5.0 or later, a Platform with catalog 5 where a Platform is used, and the disk move of each
`DEPLOYMENT_NOTES.md`. CI publishes 2.0.0 when the pull request merges.

## User stories

- As an operator of a module, I want to read the claim names before and after, so that I keep my
  data.
