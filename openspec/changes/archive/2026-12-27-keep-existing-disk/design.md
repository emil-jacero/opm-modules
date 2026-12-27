## Context

See `proposal.md`.

## Decisions

- `existingClaim` is a field of the `pvc` type and not a type of its own: the values of an instance
  then change by one line, and going back is the removal of that line.
- A Secret is read with `envFrom`, because the container schema of catalog 5 has no `secretKeyRef`.
- `jellyswarrm` keeps its shape: no instance needs the field today.

## Verified mechanics

- Rendered with the values of nine live instances: without the new fields, eight are equal to 2.0.0
  byte for byte, and `jellystat`, which did not render, now does.
- Compared with the live objects, with `existingClaim`: `radarr`, `sonarr` and `seerr` change in labels
  only. `sabnzbd` and `jellyfin` change the order of their environment too, which restarts them once.
- A node with no token and no Secret still fails to render and names the field.

## Risks / Trade-offs

- OPM no longer manages a claim that `existingClaim` names. A wrong name leaves the pod `Pending`.

## Durable decisions

- `existingClaim`, a value from a Secret and a field with two defaults: `DESIGN_PATTERNS.md` sections 2,
  4 and 6.
- The upgrade without a move: `radarr/DEPLOYMENT_NOTES.md` and the notes of the other six.
