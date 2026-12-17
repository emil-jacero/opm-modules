## Context

`proposal.md` gives the reason. This file gives the how.

- Each of the 12 modules names core in two places: one import line in `module.cue`, and one
  entry in `cue.mod/module.cue`. The catalog pin is one more entry of that file. No module has
  another dependency, and none depends on another module.
- The repo holds no test, no rendered-output fixture and no values file beside the debug
  values of each module.
- A pull request lands as one squash commit. Its title is the pull request title. The host
  fills its message from the commits of the branch, and the merger can give the message. The
  release tool bumps each module whose folder that commit touches. Only `feat`, `fix`, `perf`
  and `revert` release.
- CI runs `task check` and, for each module, `opm module publish --dry-run`. It renders no
  module. The publish job on `main` pushes each module whose version the registry does not
  hold.
- Files touched: `module.cue` and `cue.mod/module.cue` of the 12 modules; `README.md` of
  `fileflows`, `intel_gpu_exporter`, `jellyswarrm`, `radarr`, `sabnzbd` and `sonarr`; and
  `AGENTS.md` and `README.md` of the repo. The fix round after verify also touched
  `fileflows/components.cue`: two comments in `fileflows` cite a line of the core source, and
  the lines moved between the two core releases.
- No pattern of `DESIGN_PATTERNS.md` is used or changed.

## Goals / Non-Goals

**Goals:**

- Every module lists `opmodel.dev/core@v1` at `v1.2.0` and the catalog at `v4.9.0`, and no
  entry of core at major 2.
- Every module renders the same objects as before, shown by two renders of each module.
- No live text of the repo says that a module builds on core major 2 or on an alpha of it.
- An operator can read which tools a module on core major 1 needs.

**Non-Goals:**

- No change to a `#config` field, a default, a component or a rendered object.
- No move of a path major.
- No change under `.github/`, and no render step in CI.
- No step for a cluster. A cluster names each module with an exact version, and its operator
  moves it by hand.
- No rewrite of a module README beyond the sentences that the move makes false. A sentence
  that is wrong on the catalog or on a module path alone stays.
- No new name for the line that the header comments call the OPM v2 line.

## Decisions

The decisions of this change are in `decisions.md`.

## Research & Decisions

### The move on a scratch copy of the fleet

**Context**: A move of core across a major changes the catalog under every transformer. The
plan promises a minor, so it MUST be known before the build that no rendered object changes,
and which commands make the move.

**Explored**: `evidence/01-moved-fleet-trial/README.md`. Every module was copied, moved with
the planned commands and rendered before and after. The check command and the publish dry run
ran on the moved tree. The two steps of the release workflow ran on one moved module.

**Decision**: The move of a module is the import line, then
`cue mod get opmodel.dev/core@v1.2.0 opmodel.dev/catalogs/opm@v4.9.0`, then `cue mod tidy`.
The proof of the change is the render comparison.

**Rationale**: For all 12 modules every command exits 0, the diff is the same two files, and
the rendered output is byte-equal. `cue mod tidy` drops core at major 2 by itself once the
import line is changed.

### What the release does with the commit

**Context**: An operator must learn that the new minor needs tools on core major 1, and the
plan must know what version the release tool gives and how its pull request is checked.

**Explored**: `evidence/02-release-shape/README.md`: the config of the release tool, the
changelogs, the merge settings of the host and the runs of the last release pull request.

**Decision**: The title of the commit names core 1.2.0. `README.md` says once which tools a
module on core major 1 needs. The squash commit carries a body of three sentences with the
same facts.

**Rationale**: A changelog entry of a module is the title of the commit and a link, so the
title must say what moved. A body reaches `main`, and no changelog. The README is where a
consumer of the fleet starts.

## The form in files

### The move of one module

In `<module>/module.cue`, one line:

```cue
	m "opmodel.dev/core@v1"
```

Then, in the module folder:

```sh
cue mod get opmodel.dev/core@v1.2.0 opmodel.dev/catalogs/opm@v4.9.0
cue mod tidy
```

`cue.mod/module.cue` then holds these two entries, no entry of `opmodel.dev/core@v2`, and no
other changed line:

```cue
	"opmodel.dev/catalogs/opm@v4": {
		v: "v4.9.0"
	}
	"opmodel.dev/core@v1": {
		v: "v1.2.0"
	}
```

The module file MUST NOT be edited by hand, and a fleet-wide pin bump MUST NOT be run for this
move.

### The text of the modules

An edited sentence is made true as a whole. Where the same sentence holds a wrong module path
or a wrong catalog major, that word is corrected too. No other sentence changes.

| File | Now | After |
| --- | --- | --- |
| `module.cue` of `intel_gpu_device_plugin`, `jellyfin`, `jellyswarrm`, `seerr` and `sonarr`, header | `core@v2 identity reshape` | `the core identity reshape` |
| `fileflows/README.md`, the table Requirements | `` `opmodel.dev/catalogs/opm@v2` `` with `` `v2.0.0-alpha.2` ``, and `` `opmodel.dev/core@v2` `` with `` `v2.0.0-alpha.4` `` | `` `opmodel.dev/catalogs/opm@v4` `` with "`v4.9.0` or later", and `` `opmodel.dev/core@v1` `` with "`v1.2.0` or later" |
| `radarr/README.md`, `sabnzbd/README.md`, `sonarr/README.md`, the line under the first paragraph | `` `opmodel.dev/modules/<name>@v2` · pins `catalogs/opm@v2.0.0-alpha.2` + `core@v2.0.0-alpha.4`. `` | `` `jacero.se/modules/<name>@v1` · builds on `opmodel.dev/catalogs/opm@v4` from 4.9.0 + `opmodel.dev/core@v1` from 1.2.0. `` |
| `intel_gpu_exporter/README.md`, the file tree | `(core v2 identity package)` | `(the identity package)` |
| `jellyswarrm/README.md`, the note on the authoring | `` (`opmodel.dev/modules/jellyswarrm` at path major v2, core v2 + catalog v2) `` | `` (`jacero.se/modules/jellyswarrm` at path major v1, core v1 + catalog v4) `` |

Two things stay:

- The words "OPM v2 line" stay in every file. This is an assumption: the name is the generation
  of the module form, and no answer of the owner renames the line.
- `jellyswarrm/DEPLOYMENT_NOTES.md` keeps "first module ported to core v2 + catalog v2,
  2026-08-11". It is a dated note of what happened on that day.

### The texts of the repo

`AGENTS.md`:

- The section Purpose: "a CONSUMER of the published contracts (`opmodel.dev/core@v1`,
  `opmodel.dev/catalogs/opm@v4`)".
- The repository rules gain one point after the point on dependency pins, with the words of
  "Durable decisions" below.

`README.md`, one new paragraph at the end of the section "Consuming a module":

> A module of this fleet builds on core major 1 from the release whose changelog entry reads
> `build the modules on core 1.2.0`. Such a release needs tools on core major 1: the opm CLI
> 1.0.0-beta.15 or later, and in a cluster the OPM controller 1.0.0-beta.11 or later with a
> Platform on `opmodel.dev/catalogs/opm` 4.9.0 or later. An instance package that takes it pins
> the catalog 4.9.0 or later and imports core at major 1. An older opm CLI stops on such a
> release with `import failed`.

### The commit that reaches main

The pull request title is `feat(deps): build the modules on core 1.2.0`. The message of the
squash commit is this text, and the attribution line of the repo may follow it:

```text
Each module now builds on opmodel.dev/core at major 1, at v1.2.0, and on
opmodel.dev/catalogs/opm at v4.9.0. The config and the rendered objects
of every module are unchanged.

The new minor needs tools on core major 1. They are the opm CLI
1.0.0-beta.15 or later, and in a cluster the controller 1.0.0-beta.11 or
later with a Platform on the catalog 4.9.0 or later.

An instance package that takes the new minor pins the catalog 4.9.0 or
later and imports core at major 1.
```

No line of it starts with a word and an opening bracket, and it holds no `@`. The pull request
has several commits (the plan, the section, the records of the gates and the archive), so the
host would fill the squash message with the list of their messages. The merger gives the text
above as the squash message.

## The start state

The first task of the section checks two facts and stops with a report when one does not hold:

- `OPM_CLI_VERSION` in `.github/workflows/ci.yml` and in `.github/workflows/release.yml` names
  an opm CLI of `v1.0.0-beta.15` or later. A CLI of the core 2 line in CI fails on a moved
  module.
- The first public module on core major 1 is published and renders with the released CLI.
  In a new scratch folder that is inside no CUE module, with a scratch home, without
  `OPM_CONFIG` and `KUBECONFIG`, and with the registry lines of the CI workflow:

  ```sh
  opm module build opmodel.dev/modules/web_app --version 1.1.0 -o yaml
  ```

  It exits 0 and prints two objects. While that release does not exist, the command exits 2
  with "has no published version 1.1.0", and the build stops: the release and the check of
  that module come first.

No module of this fleet depends on that module. The order is a choice of risk: a fault of the
release path shows on one small module before twelve minors are published.

## After the release

The read of the published minors stands outside the commits of this change. It is made when
the twelve minors are published. For each of the 12 modules, in a scratch folder, with a
scratch home, the registry lines of the CI workflow and no cluster:

```sh
opm module build jacero.se/modules/<name> -o yaml
```

The read passes when the CLI reports the module at 1.1.0, the command exits 0, and the sha256
of the output starts with the value that `evidence/01-moved-fleet-trial/README.md` gives for
the module.

## Risks / Trade-offs

- [An operator on a CLI of the core 2 line floats onto the new minor and gets `import failed`
  with no cause] -> Accepted by the owner with the choice of a minor. `README.md` names the
  tools that the new minor needs.
- [The release tool proposes another version than the table of the proposal] -> The release
  pull request shows each version before anything is published. A wrong bump is seen there and
  is not merged.
- [The check of the release pull request does not start by itself] -> The release tool runs
  with the plain workflow token, and a run that the workflow bot starts waits for a person. A
  person starts the run of `Validate modules` on the head that holds the identity commit. The
  merge rule of the repo refuses a merge past a missing check.
- [The publish of a moved module fails in the release workflow] -> The trial ran the version
  step and the publish dry run on one moved module at 1.1.0, and both passed. A real publish
  was not run. A published version cannot be taken back: the fix is the next release.
- [Another pull request with a `feat` or `fix` title lands on a module before the release]
  -> It rides the same release pull request. The version of that module is then decided by
  both commits.
- [Another branch of the repo edits `AGENTS.md` or `README.md` at the same sentences] -> The
  later one merges `main` and keeps both edits.
- [A sentence is wrong in words that the search does not find] -> The search covers the words
  `core@v2` and `core v2`. A reader finds the rest.

## Durable decisions

- **The order of a move of core across a major** lands in `AGENTS.md`, as one point of the
  repository rules after the point on dependency pins: "A move of `opmodel.dev/core` across a
  major has an order. First change the import of core in `module.cue` to the new major. Then
  run `cue mod get` with the new core version and a catalog release that is built on it, and
  `cue mod tidy`, inside the module. A pin bump with the import untouched takes the new catalog
  and leaves two core majors in the module file. Check that exactly one entry of
  `opmodel.dev/core` remains. Render each module before and after the move, each with an opm
  CLI on its own core major, and compare the two outputs. Name the tools that the moved release
  needs in `README.md`."
- **The core line that a module consumes** lands in `AGENTS.md`, in the section Purpose, with
  the words that "The texts of the repo" gives above.

## Seam map

Settled at Architecture design.

| Part | Its tests go through | Catches | Misses | Outside systems |
| --- | --- | --- | --- | --- |
| The moved module | `task check:commit`, and `opm module vet ./<name>` with the opm CLI that the workflows install | A module that does not vet or is not formatted, an import that does not resolve, a module that the kernel does not load | A module that vets and renders another object; a module file that still lists core at major 2 beside major 1 and still vets | The registry: the real GHCR, read only. The CLI: the real release |
| The rendered objects | The render comparison: `evidence/01-moved-fleet-trial/compare.sh` on the tree of the base commit and on the built tree | An object that is added, lost or changed in any byte, for the debug values of each module | A difference that shows only with other values | The registry: the real GHCR, read only. Two real releases of the CLI |
| The publish gates | `opm module publish ./<name> --dry-run` with the opm CLI that the workflows install | A module that a gate of the publish refuses | A fault of the real push | The registry: the real GHCR, read only |
| The text that names the core line | A search of the tree for `core@v2` and `core v2`, with a written list of the lines that stay | A live sentence that still names core at major 2 as the base of a module | A sentence that is wrong in other words | None |
| What GitHub releases and publishes | Not proven by a test | Nothing | That the release pull request proposes 1.1.0 for each of the 12 modules, and that the publish job pushes them: no check of the repo can start the release tool or the publish job. The release pull request shows each version before anything is published. | GitHub Actions and the release tool, seen only after a merge |
| What a consumer gets from the registry | Not proven by a test | Nothing | That the released CLI takes the new minor from the registry and renders it: nothing is published before the merge. The read of "After the release" is made when the minors are published. | The registry and the released CLI, seen only in that read |
| An operator on tools of the core 2 line | Not proven by a test | Nothing | That such an operator gets a clear error: a CLI of the core 2 line stops on a moved module with `import failed`. That is the behaviour of released tools, and the owner accepted it. | None |

No behaviour of this change holds a critical mark in the ledger: a mark stands on a
requirement of a spec, and this repo has no specs. Two behaviours are a public contract all
the same, and the rows hold them. That every module renders the same objects is the second
row. That no `#config` field changes is seen in the diff, which holds one import line of each
`module.cue`, comment words, and no line of a config.

The owner's answers against the rows. That each module gets a minor and no other bump is the
fifth row, which no test proves; the type `feat` and the folders of the commit are seen in the
diff. That the fleet moves in one pull request is the cut. That the change moves no cluster is
seen in the diff, which holds no file about a cluster.

## Interface sheet

Settled at Program design.

### The moved module

- **Names:** the import path `opmodel.dev/core@v1`. The keys `"opmodel.dev/core@v1"` with
  `v: "v1.2.0"` and `"opmodel.dev/catalogs/opm@v4"` with `v: "v4.9.0"` in
  `<name>/cue.mod/module.cue`. `cue mod get` and `cue mod tidy`, run in the module folder.
  `task check:commit`. `opm module vet ./<name>`.
- **What a caller must know:**
  - `cue` and `task` read the registry from `CUE_REGISTRY`, and the CLI from `OPM_REGISTRY`.
    Both take the value that the CI workflow gives them. No local registry is used.
  - Order: the import line first, then `cue mod get`, then `cue mod tidy`.
  - Result: `task check:commit` exits 0. `opm module vet` exits 0.
  - Error: `task check:commit` fails when a module is not formatted or does not vet. The output
    names the module.
  - Error: after `cue mod tidy`, a key `opmodel.dev/core@v2` in a module file means that a file
    of the module still imports core at major 2.
  - Error: `opm module vet` with a CLI of the core 2 line exits 2 with `import failed` on a
    moved module. The start state prevents it.
- **What it hides:** nothing. No field and no component changes its shape.

### The rendered objects

- **Names:** `bash evidence/01-moved-fleet-trial/compare.sh <base tree> <moved tree> <opm on
  core 2> <opm on core 1> <out folder> <module>...`, run from the change folder or with the
  full path of the script. The base tree is the repo at the base commit of the change, for
  example from `git archive <base commit> | tar -x -C <folder>`. `<opm on core 2>` is the
  released opm CLI 1.0.0-beta.14. `<opm on core 1>` is the release that the workflows install.
- **What a caller must know:**
  - The script renders each named module in both trees with `opm module build . -o yaml`, from
    the debug values of the module. It runs the CLI with a scratch home and without
    `OPM_CONFIG` and `KUBECONFIG`. It writes only into the out folder, which MUST be outside
    the checkout.
  - Result: one row for each module, with the count of objects, the word `equal` and the first
    16 characters of the sha256 of the output. Exit 0 when every row is `equal`.
  - Error: exit 1 and a row with `DIFFERS` when an output differs or a render fails. The out
    folder then holds both outputs and both error files of that row.
  - The two builds of the CLI are release assets of the CLI repo. Check each against its
    `checksums.txt` before use.
- **What it hides:** how the CLI makes an instance around a module.

### The publish gates

- **Names:** `opm module publish ./<name> --dry-run`, with the opm CLI that the workflows
  install. The step "Publish gates dry-run" of the job `Validate modules`.
- **What a caller must know:**
  - The dry run pushes nothing.
  - Result: on a pull request the committed version is already published, so the dry run exits
    2 with one refusal that says the registry already holds the version. The step accepts
    exactly that.
  - Error: any other refusal, or more than one, fails the step.
- **What it hides:** how the CLI checks the identity and loads the module.

### The text that names the core line

- **Names:** `git grep -n -E 'core@v2|core v2' -- . ':!*/CHANGELOG.md' ':!openspec/changes'`.
- **What a caller must know:**
  - Result after the change: one line, the dated note of `jellyswarrm/DEPLOYMENT_NOTES.md`.
  - The changelogs and the change folders are history and are not searched.
- **What it hides:** nothing.

## Libraries

Settled at Program design.

- cue `opmodel.dev/core` v1.2.0, known. Its version changes from v2.0.0-beta.1 on module major
  2 to v1.2.0 on module major 1. It was not checked: it is a module of a registry of its own,
  which the library check does not read.
- cue `opmodel.dev/catalogs/opm` v4.9.0, known. Its version changes from v4.4.4. It was not
  checked: it is a module of a registry of its own, which the library check does not read.

## Docs

Settled at Slices and tests.

### New

- A reader must learn which tools a module on core major 1 needs, and how to tell such a
  release: `README.md`.
- A reader must learn the order of a move of core across a major, and that a pin bump alone
  leaves two core majors: `AGENTS.md`.

### Changed

- Which core a module builds on. Search the docs for `core@v2` and `core v2`.

### Retired

- `opmodel.dev/core@v2` as what a module of the fleet consumes.

### Removed

none

## Slices

### S1: The twelve modules build on core 1.2.0, and the texts say so

Delivers: Each of the 12 modules imports core from module major 1 and pins core 1.2.0 and the catalog 4.9.0 alone; each renders the same objects as before; the checks of the repo and the publish gates pass on each; no live text of the repo names core at major 2 as the base of a module; `README.md` names the tools that a module on core major 1 needs; `AGENTS.md` holds the order of a move of core across a major
Seam: The moved module; The rendered objects; The publish gates; The text that names the core line
May affect: none
Depends on: none
Done when: each of the 12 module files lists `opmodel.dev/core@v1` at `v1.2.0`, the catalog at `v4.9.0` and no key of core at major 2; `task check:commit` passes; `opm module vet` exits 0 for each of the 12 with the opm CLI that the workflows install; the render comparison prints `equal` for each of the 12 modules, so each module renders the same objects from the same config with the released CLI; the publish dry run of each of the 12 has one refusal, the version that the registry already holds; the text search prints one line, the dated note of `jellyswarrm/DEPLOYMENT_NOTES.md`; `README.md` names the opm CLI 1.0.0-beta.15 and the controller 1.0.0-beta.11; and `AGENTS.md` holds the order of a move of core across a major.
Evidence: `evidence/01-moved-fleet-trial/README.md` (outside tool: the move of every module on a scratch copy, both renders, the check command and the publish dry run on the moved tree, and the two steps of the release workflow on one moved module); `evidence/02-release-shape/README.md` (outside tool: what the release tool and the host do with the commit, and how the release pull request is checked)
