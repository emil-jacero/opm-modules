# Changelog

## [2.1.0](https://github.com/emil-jacero/opm-modules/compare/modules/jellystat/v2.0.0...modules/jellystat/v2.1.0) (2026-12-27)


### Features

* keep the disk an instance has, and read secrets by reference ([#23](https://github.com/emil-jacero/opm-modules/issues/23)) ([6f521cb](https://github.com/emil-jacero/opm-modules/commit/6f521cb034bca9ff450cf5b5d36a03b021659cc6))

## [2.0.0](https://github.com/emil-jacero/opm-modules/compare/modules/jellystat/v1.1.1...modules/jellystat/v2.0.0) (2026-12-26)


### ⚠ BREAKING CHANGES

* the eight modules are at path major v2, the Platform must have catalog 5, and each `pvc` disk must be moved. Read `DEPLOYMENT_NOTES.md` of the module first.

### Features

* move the modules with a disk to catalog 5 ([#21](https://github.com/emil-jacero/opm-modules/issues/21)) ([3f401ca](https://github.com/emil-jacero/opm-modules/commit/3f401ca5c7271c0e37761c0b94ba0cfc67e7db79))

## [1.1.1](https://github.com/emil-jacero/opm-modules/compare/modules/jellystat/v1.1.0...modules/jellystat/v1.1.1) (2026-12-26)


### Bug Fixes

* **jellystat:** use an update strategy that a statefulset accepts ([#17](https://github.com/emil-jacero/opm-modules/issues/17)) ([522d9a8](https://github.com/emil-jacero/opm-modules/commit/522d9a800b5f9a3883fdbbb82f9e6aed00f78864))

## [1.1.0](https://github.com/emil-jacero/opm-modules/compare/modules/jellystat/v1.0.2...modules/jellystat/v1.1.0) (2026-12-17)


### Features

* **deps:** build the modules on core 1.2.0 ([#9](https://github.com/emil-jacero/opm-modules/issues/9)) ([04fffd8](https://github.com/emil-jacero/opm-modules/commit/04fffd82b2b601fa45dce07ef520389c7250bf52))

## [1.0.2](https://github.com/emil-jacero/opm-modules/compare/modules/jellystat/v1.0.1...modules/jellystat/v1.0.2) (2026-09-30)


### Bug Fixes

* **deps:** bump catalog pin to opm 4.3.1 ([82adfe6](https://github.com/emil-jacero/opm-modules/commit/82adfe681b0677d2ee772784582f4d734fa268d7))
* **deps:** bump catalogs/opm to 4.4.3 ([25145f1](https://github.com/emil-jacero/opm-modules/commit/25145f1b10e4d34b2a48908845e1dc9a9131b223))
* **deps:** bump core to 2.0.0-alpha.10 and catalogs/opm to 4.4.0 ([109b344](https://github.com/emil-jacero/opm-modules/commit/109b3440e39df1f596750bc5e5e569c989be1fdf))
* **deps:** bump core to v2.0.0-alpha.12 and catalogs/opm to 4.4.1 ([7fb2179](https://github.com/emil-jacero/opm-modules/commit/7fb21793d1655a5ec3c4b6c43f01ef925d5a7fd8))
* **deps:** bump core to v2.0.0-alpha.13 and catalogs/opm to 4.4.2 ([b94a985](https://github.com/emil-jacero/opm-modules/commit/b94a9851dbf32fb849c9556bf9bf9680e216880f))
* **deps:** bump core to v2.0.0-beta.1 and catalogs/opm to 4.4.4 ([#5](https://github.com/emil-jacero/opm-modules/issues/5)) ([aaddca5](https://github.com/emil-jacero/opm-modules/commit/aaddca5f47d20dae0bcedb269cd5371fba6a0857))

## [1.0.1](https://github.com/emil-jacero/opm-modules/compare/modules/jellystat/v1.0.0...modules/jellystat/v1.0.1) (2026-09-14)


### Bug Fixes

* **deps:** bump core to v2.0.0-alpha.9 and catalogs/opm to v4.1.0 ([0e7b1a1](https://github.com/emil-jacero/opm-modules/commit/0e7b1a1f49c73d439fc493bb5680969b4b825015))
* **deps:** bump core to v2.0.0-alpha.9 and catalogs/opm to v4.1.0 ([342751d](https://github.com/emil-jacero/opm-modules/commit/342751da5e83c5099716949cedc8a1ff116294a1))
