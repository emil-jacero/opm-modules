## Why

Version 2.0.0 gives each disk of a StatefulSet a new claim, so an operator must stop the app and hand
the disk over. For nine running instances with ten disks that is the riskiest step of the upgrade. Two
modules also take their secrets only as plain strings, and `jellystat` does not render without an
explicit service name.

## What Changes

Release class for each module: `feat:`. No path major moves.

- `fileflows/`, `jellyfin/`, `jellystat/`, `radarr/`, `sabnzbd/`, `seerr/`, `sonarr/`: the optional
  `existingClaim` of `#storageVolume`.
- `fileflows/`: the optional `accessTokenSecretRef`.
- `jellystat/`: the optional `jwtSecretRef` and `database.passwordSecretRef`, `jwtSecret` and
  `database.password` become optional, and the render works with the default service name.

## Before / After

**Before**

```cue
storage: config: {type: "pvc", size: "10Gi"}
accessToken: "<clear text>"
```

**After**

```cue
storage: config: {type: "pvc", existingClaim: "radarr-radarr-config"}
accessTokenSecretRef: name: "fileflows-node-token"
```

With `existingClaim` the StatefulSet mounts the named claim and has no claim template. Without the new
fields a module renders as 2.0.0 does.

## Catalog contract

`opmodel.dev/core@v1` 1.2.0 and `opmodel.dev/catalogs/opm@v5` 5.0.0, neither moved. The change uses
`persistentClaimRef` and `envFrom`, which catalog 5.0.0 has.

## Impact

The seven module directories and `DESIGN_PATTERNS.md`. An operator who sets nothing sees no change.

## User stories

- As an operator, I want to take version 2 and keep the disk that my app has, so that no data moves.
- As an operator, I want to keep a password in a Secret, so that it does not stand in the pod spec.
