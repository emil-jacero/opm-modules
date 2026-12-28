# fileflows deployment notes

## Do not use 2.2.0 with `accessTokenSecretRef`

Version 2.2.0 gave the token to the server as an environment variable. The server writes its
environment into its log at each start, so the token stands there. Later versions give the token only
to the nodes, as before 2.2.0. If you ran 2.2.0 with this setting, make a new token on the
server's page Agents, and copy it into the Secret. The server restarts once.

## Upgrade from 1.x to 2.0.0 (catalog 5)

Version 2.0.0 uses catalog 5. Each `pvc` disk of the StatefulSet gets another claim. You must move
each disk, or fileflows cannot keep its data. A volume of type `emptyDir` or `nfs` has no disk to
move.

Follow [Move to catalog 5](https://open-platform-model.github.io/opmodel.dev/v1.5/docs/authoring/move-to-catalog-5/).

### Set a newer image first

FileFlows checks its own age. An old version does not start any more and logs "is out of date,
please upgrade to continue". On 2026-12-26 this was true for 26.07, the default of version 1.1.0 of
this module. A server that runs keeps running, but it does not come back after a restart, and the
move restarts it.

So set `image.tag` to a newer `modded-` tag while you are still on version 1.1.0, apply, and look at
the application before you move its disks. Make a backup first: a newer FileFlows changes its
database, and an older one cannot be trusted with it afterwards. Version 2.0.0 has the default
`modded-26.10`. The nodes use the same image as the server.

### Keep the disk where it is (2.1.0 or newer)

You do not have to move a disk. Name the claim that the instance has now, in the same step as the
new version:

```yaml
storage:
  data:
    existingClaim: <instance>-fileflows-data
```

The StatefulSet then mounts that claim as before, and the backup jobs that name it keep working.
`size` and `storageClass` have no effect. OPM no longer creates or deletes the claim: keep
`spec.dataPolicy` at `Keep` for the upgrade, so that the claim stays when it leaves the instance.
Leave the setting out for a new instance. The rest of this section is for a move of the disk.

### Before the upgrade

1. Use the `opm` CLI 1.5.0 or newer, and the controller 1.5.0 or newer where you use it.
2. Where you have a Platform, make it serve catalog 5 (`opmodel.dev/catalogs/opm@v5` 5.0.0) and
   keep catalog 4. The page tells you how.
3. Make a backup of the data.

### Names for this module

| StatefulSet (`STS`) | Volume (`VOL`) | Claim before (`OLD`) | Claim after (`NEW`) | Exists when |
| --- | --- | --- | --- | --- |
| `<instance>-fileflows` | `data` | `<instance>-fileflows-data` | `data-<instance>-fileflows-0` | `storage.data.type` is `"pvc"` (the default) |
| `<instance>-fileflows` | `logs` | `<instance>-fileflows-logs` | `logs-<instance>-fileflows-0` | `storage.logs` is set with `type: "pvc"` |
| `<instance>-fileflows` | `temp` | `<instance>-fileflows-temp` | `temp-<instance>-fileflows-0` | `storage.temp` is set with `type: "pvc"` |
| `<instance>-fileflows` | `<name>` | `<instance>-fileflows-<name>` | `<name>-<instance>-fileflows-0` | each `storage.media.<name>` with `type: "pvc"` |

`<name>` is the key that you gave the mount under `storage.media`. Example: the instance `fileflows`
with `storage.media.movies` has the claim `fileflows-fileflows-movies` before and
`movies-fileflows-fileflows-0` after. Move each of these claims.

A StatefulSet name of more than 54 characters stops the move, and this module has no setting that
shortens it. With the component `fileflows`, that is an instance name of more than 44 characters.

### Claims of the processing nodes

A node (`nodes.<key>`) is a Deployment. Its claims keep their names and need no move:
`<instance>-node-<key>-temp`, and `<instance>-node-<key>-<name>` for each `storage.media.<name>`
with `type: "pvc"`.

### The module path changes

The path is `jacero.se/modules/fileflows@v2`. Change it at the step of the page that applies the new
version. Your values do not change.

- `ModuleInstance` of the controller:

  ```yaml
  spec:
    module:
      path: jacero.se/modules/fileflows@v2
      version: v2.0.0
  ```

- Instance package of the CLI: change the major in the import of the module to `@v2`. Then run, in
  the folder of the package:

  ```bash
  export CUE_REGISTRY='jacero.se=ghcr.io/emil-jacero,opmodel.dev=ghcr.io/open-platform-model,registry.cue.works'
  cue mod get jacero.se/modules/fileflows@v2.0.0
  cue mod tidy
  ```
