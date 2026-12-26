## Context

See `proposal.md`.

## Decisions

The move uses `cue mod get`, `cue mod edit`, `cue mod tidy`, `cue mod rename`, `opm mod init` and
`opm module version set`. `opm mod init` alone refuses a new major while a module imports itself.

## Risks / Trade-offs

- A running instance on the new path was not tried on a cluster.

## Durable decisions

- How a module moves to another catalog major: `DESIGN_PATTERNS.md` section 14 and `AGENTS.md`.
- The claim names of each module: `jellyfin/DEPLOYMENT_NOTES.md` and the notes of the other seven.
