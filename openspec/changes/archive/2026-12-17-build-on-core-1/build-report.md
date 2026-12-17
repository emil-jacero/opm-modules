# Build report: build-on-core-1

Base: main

The local `main` ref was behind `origin/main` when the build ran, so every diff and the base
tree of the render comparison use `origin/main` at `072077c`, the merge base of the branch.

## Slices

### S1: The twelve modules build on core 1.2.0, and the texts say so

- Code commit: `b480ce5` feat(deps): build the modules on core 1.2.0
- This repo has no specs, so the slice has no tests commit. One code writer built it, with the
  check command as its test command.
- Tasks 1.1 to 1.10 are ticked. The code writer's report gives the place of each.

What the checks printed:

- Start state (1.1): `OPM_CLI_VERSION` is `v1.0.0-beta.17` in both workflows.
  `opm module build opmodel.dev/modules/web_app --version 1.1.0 -o yaml` exited 0 with 2 objects.
- `opm module vet ./<name>` with the opm CLI 1.0.0-beta.17: exit 0 for each of the 12 modules.
- The render comparison, `compare.sh` with the base tree at `072077c`, the opm CLI
  1.0.0-beta.14 before and 1.0.0-beta.17 after: `equal` for each of the 12 modules, exit 0. The
  object counts and the sha256 prefixes equal those of the trial. The identity files are
  unchanged, so each rendered object carries the module version 1.0.2 on both sides.
- The text search, `git grep -n -E 'core@v2|core v2' -- . ':!*/CHANGELOG.md' ':!openspec/changes'`:
  one line, `jellyswarrm/DEPLOYMENT_NOTES.md:7`.
- Each of the 12 module files holds exactly one key of `opmodel.dev/core`.
- `git diff --name-only 072077c -- .github`: no line.
- `task check`: exit 0, and `cue fmt` rewrote no file.
- `opm module publish ./<name> --dry-run`: exit 2 for each of the 12 modules, with one refusal,
  `refused: jacero.se/modules/<name>@v1 already holds v1.0.2`.
- `task check:commit` before the code commit: exit 0.

## Assumptions of the writers

- Does the `fileflows/README.md` table take "or later" in the version cells? Yes: the cells read
  "`v4.9.0` or later" and "`v1.2.0` or later", the words of the design table.
- Where does the new point of `AGENTS.md` wrap? At the 100-column width of the file, with the
  words of the design word for word.
- Where the header phrase "core@v2 identity reshape" breaks across two comment lines, the words
  change in place and the line wrap stays.
- Does the docs pass correct a sentence that is wrong only on the catalog major, on a module
  path, or that is dated history? No, by the non-goals of the design.

## Bugs, fix slices and leads

- No bug was fixed or left, and no fix slice was added.
- Lead: the tasks `vet` and `fmt` of `Taskfile.yml` loop over the modules and do not collect the
  exit code of each module, so a failure in a module other than the last can pass. The build ran
  `opm module vet` on each module on its own to cover it. Older than this change.
- Lead: `DESIGN_PATTERNS.md` says "Accepted for the v2 staging line (publish disabled on
  `main`)", which is no longer true. Older than this change and outside its scope.
- Lead: several READMEs and comments still name the catalog at major 2 or a module path of the
  origin repo. The design leaves them by its non-goals.

## Disputed tests, guard tests, base failures, failed checks and stops

- None. The repo has no test files.
- The check command passed before the first slice and at the code commit.
- No check failed, and the build did not stop.

## Project rules and commands

- Project rules: i2c.yaml repo.rules.commit, i2c.yaml repo.rules.release, AGENTS.md ## Text rules
- Check command: `task check:commit`, exit 0 at the code commit.

## Docs pass

No doc changed: the slice already corrected every sentence that the design names, and the docs
writer found no other sentence that the move made false inside the limits of the design.

## Fix round

Base: main (every diff used `origin/main` at `072077c`)

The first verify pass held one finding.

- D1, the docs check: `fileflows/module.cue:81` cited `#NameType` at `core/src/types.cue:10`.
  That line held `#NameType` in core 2.0.0-beta.1, and holds `#LabelsAnnotationsType` in core
  1.2.0. Route: Fix. The citation now names line 13, where core 1.2.0 holds `#NameType`.
- The same stale text in the diff: `fileflows/components.cue:549` cited
  `core/src/module_instance.cue:79-94`. The cited lines moved down by one line in core 1.2.0, so
  the citation now names 80-95, with the same content.
- Left as they are, because they were false already in core 2.0.0-beta.1 and the move did not
  make them false: `fileflows/module.cue:40` (`module_instance.cue:68-74`) and
  `fileflows/module.cue:390` (`component.cue:13`). They are leads.

Commit: `813d4ea` docs(fileflows): cite the core 1.2.0 lines in two comments. Only the line
numbers of two comments changed.

Leads of the first pass, kept for the owner:

- Suggestion S1: task 1.10 names a commit type, `feat(deps)`.
- The core and catalog versions now stand in six READMEs, so the next move of core edits each
  of them again.
- `AGENTS.md` names `task deps:update` committed as `fix(deps)` for a fleet-wide bump, and the
  new point describes a move that this change commits as `feat(deps)`.
- Sentences that are wrong on the catalog alone stay, by the non-goals of the design.
- The tasks `vet` and `fmt` of `Taskfile.yml` do not collect the exit code of each module.
- An empty `openspec/specs/` folder stands in the working tree. Git does not track it.

Project rules: i2c.yaml repo.rules.commit, i2c.yaml repo.rules.release, AGENTS.md ## Text rules
Check command: `task check:commit`, exit 0 at the fix commit.

### Answers

None.
