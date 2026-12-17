# What the release of this repo does with a commit

Read on 2026-12-17, from the files of the repo at commit `072077c` and from the host with
`gh`, read only. No release was started.

## Question

What version does a `feat` commit over the 12 module folders give, where does a commit body
reach, and does the check of the release pull request run by itself?

## The version

- `release-please-config.json` holds one package for each of the 12 modules, with
  `release-type: simple`, and one combined release pull request.
- `.release-please-manifest.json` holds `1.0.2` for each module.
- The changelogs show the rule at work: each `fix(deps)` commit over the module folders gave
  each module the next patch, from `1.0.0` to `1.0.1` and to `1.0.2`.
- A `feat` commit that touches the folder of a module gives that module the next minor. So
  each module goes from `1.0.2` to `1.1.0`. This was read, not run: the release pull request
  shows each version before anything is published.

## The commit body

- The host keeps the commit message in a squash: `squash_merge_commit_title` is
  `COMMIT_OR_PR_TITLE`, and `squash_merge_commit_message` is `COMMIT_MESSAGES`.
- The commit `aaddca5` on `main` shows it: its body of four lines came from the branch commit.
- The changelog entry of that commit, in each module, is its title and a link, and no line of
  its body.
- So a body reaches `main` and `git log`. It does not reach a changelog, and an operator who
  reads the changelog of a module sees the title alone.

## The check of the release pull request

The release tool runs with the plain workflow token. The last release pull request, number 3,
shows what follows:

| Head | Who started the run of `Validate modules` | Result |
| --- | --- | --- |
| `a718978` `chore: release main` | the workflow bot | no job ran; the run ended as a failure |
| `cb67aea` `chore: advance identity.Version to the released versions`, first try | the workflow bot | no job ran; the try ended as `action_required` |
| `cb67aea`, second try | the owner | success |

- A run that the workflow bot starts on the release branch gets no job: it waits for a person
  (`action_required`), and the host closes a run that nobody starts as failed after 30 days.
- The history of the repo holds 20 runs of the release branch. 18 failed. The two green ones,
  on 2026-09-14 and on 2026-09-30, are a second try that the owner started.
- So the check of a release pull request does not turn green by itself. A person starts the
  run on the head that holds the identity commit.

## Other facts

- `main` has no branch protection and no ruleset. No check is required by the host.
- The branch `release-please--branches--main` of the last release is still on the remote. Its
  head is the merged release. The identity step of the release workflow fetches that branch,
  and finds no difference when no release is open.
- The identity step sets each version on the release branch with `opm module version set` and
  pushes one more commit, so a release pull request has two commits of the workflow bot.
