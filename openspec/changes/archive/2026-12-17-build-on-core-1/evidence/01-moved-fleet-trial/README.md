# The move of the fleet on a scratch copy

Run on 2026-12-17, on a copy of the tree at commit `072077c` in a scratch folder. Nothing was
published, no registry was started and no cluster was read. The registry was the real GHCR,
read only, with the two registry lines of the CI workflow.

## Question

Is the move of a module to core 1.2.0 a plain pin move, and does each module render the same
objects after it?

## Tools

- cue 0.17.1.
- The opm CLI 1.0.0-beta.14, the last release on core major 2, for the render before the move.
- The opm CLI 1.0.0-beta.17, the release that the workflows install, for everything after it.
- Both are release assets of the CLI repo, checked against their `checksums.txt`.
- Each run of the CLI had a scratch home, and no `OPM_CONFIG` and no `KUBECONFIG`.

## The move of one module

In the module folder, as `trial.sh` runs it:

```sh
# the one import line of module.cue: "opmodel.dev/core@v2" becomes "opmodel.dev/core@v1"
cue mod get opmodel.dev/core@v1.2.0 opmodel.dev/catalogs/opm@v4.9.0
cue mod tidy
cue vet ./...
cue fmt --check ./...
opm module vet .
opm module build . -o yaml
```

The trial changed the import line with `sed`. The line is source and not a pin. The pins were
moved only by `cue mod get` and `cue mod tidy`.

`opmodel.dev/catalogs/opm` 4.9.0 is the newest release of its major 4 on the day of the trial,
and the first that is built on core major 1.

## Result: every module is a two-file move with equal output

Before: the module as the repo holds it (core `2.0.0-beta.1`, catalog `4.4.4`), rendered from
its debug values with the CLI 1.0.0-beta.14. After: the moved module, rendered with the CLI
1.0.0-beta.17. The two outputs were compared byte for byte. The last column holds the first 16
characters of the sha256 of the output.

| Module | Files that differ | get | tidy | cue vet | fmt check | opm vet | build | Objects | Output |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| fileflows | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 8 | equal (68963dbee81e9c77) |
| intel_gpu_device_plugin | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 1 | equal (5729bf3ea91178ea) |
| intel_gpu_exporter | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 2 | equal (62125fdffc370f12) |
| jellyfin | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 7 | equal (b6143cb5689a2ea2) |
| jellystat | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 7 | equal (a24c3b0e238eb344) |
| jellyswarrm | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 5 | equal (0a10174d74426652) |
| nvidia_device_plugin | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 1 | equal (c27341fa22ac113e) |
| nvidia_gpu_exporter | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 2 | equal (d88deb3f33fe3364) |
| radarr | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 4 | equal (dba9baeef892abc3) |
| sabnzbd | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 4 | equal (5d4a0ad07b612a2d) |
| seerr | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 4 | equal (b0b44ba9aa958bbe) |
| sonarr | cue.mod/module.cue module.cue | 0 | 0 | 0 | 0 | 0 | 0 | 4 | equal (edab39ace74f73c5) |

After the move each module file holds these two entries and no other:

```cue
deps: {
	"opmodel.dev/catalogs/opm@v4": {
		v: "v4.9.0"
	}
	"opmodel.dev/core@v1": {
		v: "v1.2.0"
	}
}
```

No module lists another dependency, before or after. No module of the fleet imports another
module.

No module holds a values file beside its debug values, so each module was rendered once.

## The check command on the moved tree

`task check:commit` on the tree with all 12 modules moved: exit 0. It ran the format check and
the vet of each module, and the check of the durable decisions.

## The publish gates on the moved tree

`opm module publish --dry-run ./<name>` with the CLI 1.0.0-beta.17, for each of the 12 moved
modules: exit 2 with one refusal, "already holds v1.0.2". The CI step accepts exactly that
outside a release.

On a copy of the moved `radarr`, the two steps of the release workflow:

- `opm module version set 1.1.0 ./radarr`: exit 0, "Set module version 1.0.2 -> 1.1.0".
- `opm module publish --dry-run ./radarr`: exit 0, "GO", with the tag `v1.1.0` and "kernel
  loader accepted". Nothing was pushed.

## The comparison script

`compare.sh` is the render comparison of the change. It takes the tree of the base commit and
the built tree, and renders each named module in both. It ran on the base copy and the moved
copy of the trial: one row with `equal` for each of the 12 modules, with the same object counts
and the same sha256 values as the table above, and exit 0.

## Not covered

- A real publish, and the release tool. No test of the repo can start them.
- Other values than the debug values of each module.
- A moved module in a cluster.
