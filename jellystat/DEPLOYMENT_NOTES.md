# jellystat deployment notes

## Upgrade from 1.x to 2.0.0 (catalog 5)

Version 2.0.0 uses catalog 5. Each `pvc` disk of a StatefulSet gets another claim. You must move
each disk, or jellystat cannot keep its data. A volume of type `emptyDir` or `nfs` has no disk to
move.

Follow [Move to catalog 5](https://open-platform-model.github.io/opmodel.dev/v1.5/docs/authoring/move-to-catalog-5/).

### Keep the disk where it is (2.1.0 or newer)

You do not have to move a disk. Name the claim that the instance has now, in the same step as the
new version:

```yaml
storage:
  backup:
    existingClaim: <instance>-jellystat-backup
database:
  bundled:
    storage:
      existingClaim: <instance>-postgres-data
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
| `<instance>-jellystat` | `backup` | `<instance>-jellystat-backup` | `backup-<instance>-jellystat-0` | `storage.backup.type` is `"pvc"` (the default) |
| `<instance>-postgres` | `data` | `<instance>-postgres-data` | `data-<instance>-postgres-0` | `database.mode` is `"bundled"` (the default) and `database.bundled.storage.type` is `"pvc"` (the default) |

A StatefulSet name of more than 54 characters stops the move, and this module has no setting that
shortens it. With the component `jellystat`, that is an instance name of more than 44 characters.
With the component `postgres`, that is an instance name of more than 45 characters.

### The bundled database and version 1.1.0

Kubernetes refuses the `postgres` StatefulSet of version 1.1.0 (`updateStrategy: Recreate`).
Look before you start:

```bash
kubectl get statefulset <instance>-postgres -n <namespace>
```

If it does not exist, the database never ran from this module. A claim `<instance>-postgres-data`
can exist all the same. Make sure that it holds no data that you need, and delete it before you
apply 2.0.0.

### The module path changes

The path is `jacero.se/modules/jellystat@v2`. Change it at the step of the page that applies the new
version. Your values do not change.

- `ModuleInstance` of the controller:

  ```yaml
  spec:
    module:
      path: jacero.se/modules/jellystat@v2
      version: v2.0.0
  ```

- Instance package of the CLI: change the major in the import of the module to `@v2`. Then run, in
  the folder of the package:

  ```bash
  export CUE_REGISTRY='jacero.se=ghcr.io/emil-jacero,opmodel.dev=ghcr.io/open-platform-model,registry.cue.works'
  cue mod get jacero.se/modules/jellystat@v2.0.0
  cue mod tidy
  ```
