## Why

The OPM tools build on `opmodel.dev/core@v1` since their December 2026 betas: the opm CLI from
1.0.0-beta.15 and the controller from 1.0.0-beta.11. Every module of this fleet still builds on
`opmodel.dev/core@v2` at `v2.0.0-beta.1`, so the released tools cannot render one of them. Core
1.2.0 holds the same schema as the core 2 betas, so the fleet can move with no change to what
it renders.

The tools reach 1.0.0 on core 1.2.0. The fleet must render with them before those tags.

## What Changes

Each of the 12 modules moves to `opmodel.dev/core@v1` at `v1.2.0` and to
`opmodel.dev/catalogs/opm@v4` at `v4.9.0`. The move of a module is two files: the import line
of core in `module.cue`, and the two pins in `cue.mod/module.cue`. No `#config` field, no
default and no rendered object changes. Nothing is **BREAKING** by the rule of the repo, and no
path major moves.

One section, one pull request, one commit over the twelve folders.

- **`fileflows/`, `intel_gpu_device_plugin/`, `intel_gpu_exporter/`, `jellyfin/`,
  `jellystat/`, `jellyswarrm/`, `nvidia_device_plugin/`, `nvidia_gpu_exporter/`, `radarr/`,
  `sabnzbd/`, `seerr/`, `sonarr/`** (release class `feat:` for each, 1.0.2 becomes 1.1.0)
  - The import line and the pins of each module.
  - The header comment of `module.cue` in `intel_gpu_device_plugin`, `jellyfin`, `jellyswarrm`,
    `seerr` and `sonarr` no longer names core at major 2.
  - The sentence of 6 module READMEs that names core at major 2 or an alpha of it is made
    true: `fileflows`, `intel_gpu_exporter`, `jellyswarrm`, `radarr`, `sabnzbd` and `sonarr`.
- **The texts of the repo**: `AGENTS.md` names `opmodel.dev/core@v1` as the contract that a
  module consumes, and gains the order of a move of core across a major. `README.md` says
  which tools a module on core major 1 needs.

Left out: the workflows, a render step in CI, the steps for a cluster, and each sentence that
is wrong on the catalog or on a module path alone.

## Before / After

No `#config` field and no component changes. The change is in what each module imports and
pins. Shown for `jellyfin`; the other eleven modules change the same lines.

**Before**

```cue
// jellyfin/module.cue
import (
	id "jacero.se/modules/jellyfin/identity"
	m "opmodel.dev/core@v2"
	res "opmodel.dev/catalogs/opm/resources/v1beta1"
	tr "opmodel.dev/catalogs/opm/traits/v1beta1"
)

// jellyfin/cue.mod/module.cue
deps: {
	"opmodel.dev/catalogs/opm@v4": {
		v: "v4.4.4"
	}
	"opmodel.dev/core@v2": {
		v: "v2.0.0-beta.1"
	}
}
```

**After**

```cue
// jellyfin/module.cue
import (
	id "jacero.se/modules/jellyfin/identity"
	m "opmodel.dev/core@v1"
	res "opmodel.dev/catalogs/opm/resources/v1beta1"
	tr "opmodel.dev/catalogs/opm/traits/v1beta1"
)

// jellyfin/cue.mod/module.cue
deps: {
	"opmodel.dev/catalogs/opm@v4": {
		v: "v4.9.0"
	}
	"opmodel.dev/core@v1": {
		v: "v1.2.0"
	}
}
```

The rendered objects are byte-equal before and after, for every module. The trial rendered
each module from its debug values with the last CLI on core major 2 and, after the move, with
the released CLI on core major 1: 1 to 8 objects per module. The record is
`evidence/01-moved-fleet-trial/README.md`.

## Catalog contract

- `opmodel.dev/core@v1` at `v1.2.0`, and `opmodel.dev/catalogs/opm@v4` at `v4.9.0`, which is
  the first catalog release that is built on core major 1 and the newest release of its line.
- A fleet-wide pin bump MUST NOT run first. It moves a pin only inside the major that a module
  lists. With the import line untouched it takes the new catalog and leaves core at major 1
  and at major 2 in one module file. The pins move with `cue mod get` and `cue mod tidy` in
  each module, after the import line.
- The change needs no catalog member that does not exist.
- No module has another dependency.

## Impact

| Module | Path major | Version now | After the release |
| --- | --- | --- | --- |
| `fileflows` | 1 | 1.0.2 | 1.1.0 |
| `intel_gpu_device_plugin` | 1 | 1.0.2 | 1.1.0 |
| `intel_gpu_exporter` | 1 | 1.0.2 | 1.1.0 |
| `jellyfin` | 1 | 1.0.2 | 1.1.0 |
| `jellystat` | 1 | 1.0.2 | 1.1.0 |
| `jellyswarrm` | 1 | 1.0.2 | 1.1.0 |
| `nvidia_device_plugin` | 1 | 1.0.2 | 1.1.0 |
| `nvidia_gpu_exporter` | 1 | 1.0.2 | 1.1.0 |
| `radarr` | 1 | 1.0.2 | 1.1.0 |
| `sabnzbd` | 1 | 1.0.2 | 1.1.0 |
| `seerr` | 1 | 1.0.2 | 1.1.0 |
| `sonarr` | 1 | 1.0.2 | 1.1.0 |

The release tool decides each version from the commit type. The table is what `feat:` gives on
the versions of today.

What an operator of a module has to do:

- Nothing changes in the config or in the rendered objects.
- The new minor needs tools on core major 1: the opm CLI 1.0.0-beta.15 or later, and in a
  cluster the controller 1.0.0-beta.11 or later with a Platform on the catalog 4.9.0 or later.
- An instance package that takes the new minor pins that minor and the catalog 4.9.0 or later,
  and imports core at major 1.
- A CLI of the core 2 line (1.0.0-beta.14 and older) cannot render the new minor. It stops with
  `import failed` and does not name the cause. An operator on such a CLI who floats inside a
  major meets this. Those tools are betas, and a cluster names an exact version. The owner
  accepted this cost with the choice of a minor.

## User stories

- As an operator of a module, I want each module to render with the released opm CLI, so that
  I can use the tools that reach 1.0.0.
- As an operator of a module, I want the new minor to render the same objects from the same
  config, so that taking it changes nothing in my cluster.
- As an operator of a module, I want to read which tools a module on core major 1 needs, so
  that I move the tools and the module together.
- As a module author, I want the order of a move of core across a major written down, so that
  the next move does not leave two core majors in one module.
