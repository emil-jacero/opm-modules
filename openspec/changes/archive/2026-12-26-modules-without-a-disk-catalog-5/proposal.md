## Why

The owner decided on 2026-12-26 to move all modules to catalog 5 now. These four modules have no
claim.

## What Changes

Release class for each module: `feat:`. No path major moves.

- `intel_gpu_device_plugin/`, `intel_gpu_exporter/`, `nvidia_device_plugin/`,
  `nvidia_gpu_exporter/`: catalog 5.0.0, imports at `v1beta2`, a `README.md` note.

No `#config` field and no default changes.

## Before / After

**Before**

```cue
res "opmodel.dev/catalogs/opm/resources/v1beta1"
deps: "opmodel.dev/catalogs/opm@v4": v: "v4.9.0"
```

**After**

```cue
res "opmodel.dev/catalogs/opm/resources/v1beta2"
deps: "opmodel.dev/catalogs/opm@v5": v: "v5.0.0"
```

The rendered objects differ in the version labels and in `serviceAccount: ""` in the pod spec,
which catalog 4.9.0 to 4.11.0 added.

## Catalog contract

`opmodel.dev/core@v1` 1.2.0, not moved. `opmodel.dev/catalogs/opm@v5` 5.0.0.

## Impact

The four module directories. From the new minor, a Platform must have catalog 5 and the
controller must be 1.5.0. Without them the new version is refused and the app keeps running.

## User stories

- As an operator of a module, I want the new minor to run the same objects, so that taking it
  changes nothing in my cluster.
