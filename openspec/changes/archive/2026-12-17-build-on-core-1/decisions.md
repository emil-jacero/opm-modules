# Decisions

The ledger tool printed this file from questions.yaml. Do not edit it: the next print writes it again.

## Least confident

### Where does an operator of a module read what the new minor needs?

> The README of the repo says once which tools a module on core major 1 needs, and the commit carries a short body with the same facts

**Doubt:** A body gives the release tool more text to parse for a reader who rarely looks at git log, and the changelog of a module still shows the title alone.

### Which text does the change correct?

> Each sentence that says the fleet or a module builds on core major 2 or on a prerelease core; an edited sentence is made true as a whole, and a dated note of history stays

**Doubt:** The owner may want the smallest diff, and take a corrected module path or catalog major in an edited sentence as unasked work.

### What do the header comments call the line after the move?

> The words OPM v2 line stay

**Doubt:** A reader of the words OPM v2 line beside an import of core at major 1 may take the name for the core major, and only the owner can rename the line.

### When may the move of this fleet start?

> After opmodel.dev/modules/web_app is published at v1.1.0 and its check with the released opm CLI has passed

**Doubt:** No module of this fleet depends on the public module, so the wait buys only an earlier sight of a release fault and may hold this fleet for no fault of its own.

### In which form do the corrected README sentences name the pins?

> The major of core and of the catalog, with the release from which the module builds on it

**Doubt:** The sentences said pins, and a reader may expect the exact pin there and not a lower bound.

## Product design

| Decision | Decided | By |
| --- | --- | --- |
| Does a moved module get a new minor or a new major? | A new minor of each module | owner |
| Does the fleet move in one pull request or module by module? | One pull request, one commit over the twelve folders | owner |
| Does the change move a cluster to the new minors? | No: the change touches no cluster and writes no cluster step into the repo | owner |
| Which releases of core and of the catalog do the modules pin? | opmodel.dev/core at v1.2.0 and opmodel.dev/catalogs/opm at v4.9.0 | agent |
| Where does an operator of a module read what the new minor needs? | The README of the repo says once which tools a module on core major 1 needs, and the commit carries a short body with the same facts | agent |
| Which text does the change correct? | Each sentence that says the fleet or a module builds on core major 2 or on a prerelease core; an edited sentence is made true as a whole, and a dated note of history stays | agent |
| What do the header comments call the line after the move? | The words OPM v2 line stay | agent |
| What stays out of the change? | The workflows, a render step in CI, every text that is wrong on the catalog or the module path alone, the flow config, and the token of the release tool | agent |
| When may the move of this fleet start? | After opmodel.dev/modules/web_app is published at v1.1.0 and its check with the released opm CLI has passed | agent |

### Does a moved module get a new minor or a new major?

> A new minor of each module

**Why:** Decided on 2026-12-12 for the road to 1.0.0: each module gets a new minor, not a new major.

**Not chosen:**

- A new major of each module, with a new module path: Twelve new paths for a change that alters no object and no config field

---

### Does the fleet move in one pull request or module by module?

> One pull request, one commit over the twelve folders

**Why:** Decided on 2026-12-17 with the design of the fleet moves: this fleet moves in one pull request, one commit over the twelve folders.

**Not chosen:**

- One pull request for each module: Twelve reviews and twelve releases of the same mechanical change

---

### Does the change move a cluster to the new minors?

> No: the change touches no cluster and writes no cluster step into the repo

**Why:** Decided on 2026-12-17: the owner moves the cluster by hand later, and no command of this work runs against a cluster.

**Not chosen:**

- Yes: the change holds the steps for a cluster: Steps of one cluster in a repo of module source go stale with that cluster

---

### Which releases of core and of the catalog do the modules pin?

> opmodel.dev/core at v1.2.0 and opmodel.dev/catalogs/opm at v4.9.0

**Why:** Core 1.2.0 is the release that the tools build on, and 4.9.0 is the only catalog release on core major 1.

---

### Where does an operator of a module read what the new minor needs?

> The README of the repo says once which tools a module on core major 1 needs, and the commit carries a short body with the same facts

**Why:** The README of the repo is where a consumer of the fleet starts, and the body keeps the reason beside the commit that the release tool reads.

**Not chosen:**

- The commit body alone: A body reaches git log and no changelog, and an operator does not read git log
- A line in the README of each of the 12 modules: Twelve copies of one sentence, which drift

---

### Which text does the change correct?

> Each sentence that says the fleet or a module builds on core major 2 or on a prerelease core; an edited sentence is made true as a whole, and a dated note of history stays

**Why:** A sentence that the change touches must be true when the change lands, and the change touches no sentence that the move leaves as it was.

**Not chosen:**

- Only the words on core in those sentences: The edited sentence would still name a module path and a catalog major that are wrong
- Every stale sentence of every README, also one that names only the catalog: A rewrite of texts that the move does not make false, in a commit that releases 12 modules

---

### What do the header comments call the line after the move?

> The words OPM v2 line stay

**Why:** The name is used across the OPM repos, and this change follows them.

**Not chosen:**

- A new name for the line in every text: A new name is a decision for every repo that uses the name, not for one change of this fleet

---

### What stays out of the change?

> The workflows, a render step in CI, every text that is wrong on the catalog or the module path alone, the flow config, and the token of the release tool

**Why:** Each of them is its own change, and none is needed for a module to build on core 1.2.0.

---

### When may the move of this fleet start?

> After opmodel.dev/modules/web_app is published at v1.1.0 and its check with the released opm CLI has passed

**Why:** No module of this fleet depends on that module, so the order is a choice of risk: the fault shows on one small module first.

**Not chosen:**

- At once, with no tie to another fleet: Twelve published minors cannot be taken back, and a fault of the release path would show on all twelve at once

---

### Critical behaviours

No behaviour of this change is marked as critical.

## Architecture design

| Decision | Decided | By |
| --- | --- | --- |
| What are the parts of the change? | The moved module, the rendered objects, the publish gates, the text that names the core line, what GitHub releases and publishes, what a consumer gets from the registry, and an operator on tools of the core 2 line | agent |
| How is the change delivered? | One section with the twelve moves, the texts and the durable rule, in one pull request | agent |
| Test seam of the moved module: where is a moved module checked? | task check:commit, and opm module vet for each module with the opm CLI that the workflows install | agent |
| Test seam of the rendered objects: where is it shown that a module renders the same objects? | The render comparison: each module rendered from the tree of the base commit with the last opm CLI on core major 2, and from the built tree with the opm CLI that the workflows install, compared byte for byte | agent |
| Test seam of the publish gates: where are the gates of a publish checked? | opm module publish --dry-run for each module, with the opm CLI that the workflows install | agent |
| Test seam of the text: where is it shown that no text names core major 2 as the base of the fleet? | A search of the tree for the words on core at major 2, with a written list of the lines that stay | agent |
| Test seam of what GitHub releases and publishes: can a check of the repo show the release? | Not proven by a test: no check of the repo can start the release tool or the publish job | agent |
| Test seam of what a consumer gets from the registry: can a check of the repo show it? | Not proven by a test: the read of the published minors is made after the release, outside the commits of the change | agent |
| Test seam of an operator on tools of the core 2 line: is that operator checked? | Not proven by a test: the README of the repo names the tools that the new minor needs | agent |
| Gap check: which seam catches that each module gets a new minor and no other bump? | No seam catches it: it is not proven by a test, and it is seen in the type feat of the commit and in the release pull request | agent |

### What are the parts of the change?

> The moved module, the rendered objects, the publish gates, the text that names the core line, what GitHub releases and publishes, what a consumer gets from the registry, and an operator on tools of the core 2 line

**Why:** Each part is checked in another way, or cannot be checked by the repo at all.

---

### How is the change delivered?

> One section with the twelve moves, the texts and the durable rule, in one pull request

**Why:** One pattern applied across the modules is one section, and main is true after one commit.

**Not chosen:**

- Two sections: the moves, then the texts: Between the two commits the texts would name core major 2 for modules that build on core major 1, and a text commit that touches a module folder with a releasing type would cut a second release

---

### Test seam of the moved module: where is a moved module checked?

> task check:commit, and opm module vet for each module with the opm CLI that the workflows install

**Why:** The repo checks a module at this seam only. It catches a module that does not vet, an import that does not resolve and a module that the kernel does not load. It misses a module that vets and renders another object.

---

### Test seam of the rendered objects: where is it shown that a module renders the same objects?

> The render comparison: each module rendered from the tree of the base commit with the last opm CLI on core major 2, and from the built tree with the opm CLI that the workflows install, compared byte for byte

**Why:** Only two renders show every object. It catches an object that is added, lost or changed in any byte for the debug values of each module. It misses a difference that shows only with other values.

---

### Test seam of the publish gates: where are the gates of a publish checked?

> opm module publish --dry-run for each module, with the opm CLI that the workflows install

**Why:** It is the seam that CI uses. It catches a module that a gate of the publish refuses. It misses a fault of the real push.

---

### Test seam of the text: where is it shown that no text names core major 2 as the base of the fleet?

> A search of the tree for the words on core at major 2, with a written list of the lines that stay

**Why:** A search is the only check of prose that the repo can run. It catches a live sentence that still names core at major 2. It misses a sentence that is wrong in other words.

---

### Test seam of what GitHub releases and publishes: can a check of the repo show the release?

> Not proven by a test: no check of the repo can start the release tool or the publish job

**Why:** The release pull request shows each version before anything is published, and the trial ran the version step and the publish dry run on one moved module.

---

### Test seam of what a consumer gets from the registry: can a check of the repo show it?

> Not proven by a test: the read of the published minors is made after the release, outside the commits of the change

**Why:** The change cannot hold a check of a version that does not exist while it is built.

---

### Test seam of an operator on tools of the core 2 line: is that operator checked?

> Not proven by a test: the README of the repo names the tools that the new minor needs

**Why:** The behaviour is that of released tools, which this repo cannot change.

---

### Gap check: which seam catches that each module gets a new minor and no other bump?

> No seam catches it: it is not proven by a test, and it is seen in the type feat of the commit and in the release pull request

**Why:** No check of the repo runs the release tool. The row on what GitHub releases holds the words.

## Program design

| Decision | Decided | By |
| --- | --- | --- |
| Which commands move the pins of a module across the core major? | The import line of module.cue first, then cue mod get with core v1.2.0 and the catalog v4.9.0, then cue mod tidy, inside the module | rule |
| Is the render comparison a file of the repo? | No: its commands stand in the design, and the script that ran them in the trial stands in the evidence of the change | agent |
| Which library versions change? | opmodel.dev/core from v2.0.0-beta.1 on module major 2 to v1.2.0 on module major 1, and opmodel.dev/catalogs/opm from v4.4.4 to v4.9.0 | agent |
| What does the build do when the start state does not hold? | The first task checks both facts and stops with a report when one does not hold | agent |
| Which title, type and body does the commit carry? | feat(deps): build the modules on core 1.2.0, with a body of three sentences on the tools and on an instance package | agent |
| In which form do the corrected README sentences name the pins? | The major of core and of the catalog, with the release from which the module builds on it | agent |
| Where does the rule for a later move of core across a major land? | AGENTS.md, in the repository rule on dependency pins | agent |

### Which commands move the pins of a module across the core major?

> The import line of module.cue first, then cue mod get with core v1.2.0 and the catalog v4.9.0, then cue mod tidy, inside the module

**Why:** The guide names the two commands, and the trial shows that cue mod tidy drops core at major 2 once the import line is changed.

---

### Is the render comparison a file of the repo?

> No: its commands stand in the design, and the script that ran them in the trial stands in the evidence of the change

**Why:** The comparison is the proof of one change, not a check that the repo runs again.

**Not chosen:**

- Yes: a task of the repo: A task that needs a CLI of the core 2 line has no use after this move

---

### Which library versions change?

> opmodel.dev/core from v2.0.0-beta.1 on module major 2 to v1.2.0 on module major 1, and opmodel.dev/catalogs/opm from v4.4.4 to v4.9.0

**Why:** They are the two pins of every module. Neither was checked by the library check, which does not read a registry of its own.

---

### What does the build do when the start state does not hold?

> The first task checks both facts and stops with a report when one does not hold

**Why:** A stop before the first edit costs nothing, and a moved fleet with a CLI of the core 2 line in CI fails its check.

---

### Which title, type and body does the commit carry?

> feat(deps): build the modules on core 1.2.0, with a body of three sentences on the tools and on an instance package

**Why:** The operators gain modules that the released tools render, and the owner chose a minor.

**Not chosen:**

- fix(deps), as the earlier pin bumps of the repo: fix gives a patch, and the owner chose a minor

---

### In which form do the corrected README sentences name the pins?

> The major of core and of the catalog, with the release from which the module builds on it

**Why:** A major with a lower bound stays true through the next pin bumps.

**Not chosen:**

- The exact pins of this release: The sentence is false again at the next pin bump
- No pin text: the sentence goes: A removed sentence is more than the move asks for

---

### Where does the rule for a later move of core across a major land?

> AGENTS.md, in the repository rule on dependency pins

**Why:** A reader who bumps a pin reads that rule first.

**Not chosen:**

- DESIGN_PATTERNS.md: That file holds CUE patterns of a module, and the rule on pins already stands in AGENTS.md

## Slices and tests

| Decision | Decided | By |
| --- | --- | --- |
| How is the change cut into slices? | One slice: the twelve modules build on core 1.2.0, and the texts say so | agent |

### How is the change cut into slices?

> One slice: the twelve modules build on core 1.2.0, and the texts say so

**Why:** A change of one slice is not cut.
