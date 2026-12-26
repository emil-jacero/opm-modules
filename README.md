# opm-modules

Personal [OPM](https://opmodel.dev) module fleet: media and GPU-transcoding applications as CUE
modules, published as `jacero.se/modules/<name>` at each module's path major to `ghcr.io/emil-jacero`.

Migrated in 2026-09 from [open-platform-model/modules](https://github.com/open-platform-model/modules),
whose `opmodel.dev/modules/*` namespace carries business and enterprise modules only. Every module
here starts its own line at `1.0.0`.

## Consuming a module

Map the domain before anything resolves; an unmapped domain falls through to `registry.cue.works`:

```sh
export CUE_REGISTRY='jacero.se=ghcr.io/emil-jacero,opmodel.dev=ghcr.io/open-platform-model,registry.cue.works'
export OPM_REGISTRY="$CUE_REGISTRY"
cue mod get jacero.se/modules/jellyfin@v2
```

The same mapping goes into an opm-operator `--registry` flag or `~/.opm/config.cue`.

A module of this fleet builds on core major 1 from the release whose changelog entry reads
`build the modules on core 1.2.0`. Such a release needs tools on core major 1: the opm CLI
1.0.0-beta.15 or later, and in a cluster the OPM controller 1.0.0-beta.11 or later with a
Platform on `opmodel.dev/catalogs/opm` 4.9.0 or later. An instance package that takes it pins
the catalog 4.9.0 or later and imports core at major 1. An older opm CLI stops on such a
release with `import failed`.

Each module builds on one major of `opmodel.dev/catalogs/opm`, `@v4` or `@v5`. A release on
catalog 5 needs a Platform that serves catalog 5 (where you have a Platform) and the controller
and the opm CLI 1.5.0 or later. The `DEPLOYMENT_NOTES.md` of a module with a disk says how to
move the disk.

## Module anatomy

```text
<module-name>/
  cue.mod/module.cue      CUE module manifest — jacero.se/modules/<name>@vN
  identity/identity.cue   committed identity package (ModulePath + Version)
  module.cue              module metadata + #config schema
  components.cue          component definitions (catalog blueprints/traits/resources)
  README.md               usage, architecture, quick start
  DEPLOYMENT_NOTES.md     issues and fixes found during deployment
```

## Working here

- `AGENTS.md` — repo working rules (read first).
- `DESIGN_PATTERNS.md` — reusable CUE patterns across modules.
- `Taskfile.yml` — `task fmt` / `task vet` / `task tidy` / `task check`. There is no publish
  task: publishing is CI's, through `opm module publish` on every push to `main`.
- `release-please-config.json` / `.release-please-manifest.json` — per-module version decisions.
  release-please writes the manifest and the changelogs; `opm module version set` is the only
  writer of a module's `identity/identity.cue`.
