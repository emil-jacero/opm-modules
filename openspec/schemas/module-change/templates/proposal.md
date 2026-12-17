## Why

<!-- Explain the motivation for this change. What problem does this solve? Why now? -->

## What Changes

<!-- Group by module directory. Be specific about new modules, #config fields, components,
     rendered objects, or removals. Mark breaking changes with **BREAKING**; a break moves
     the module's path major, so name the new major. -->

## Before / After

<!-- The CUE shape of every #config field and component this change touches, as CUE, not
     prose. "Before" is "none" for a new module. Add the rendered object's shape where rendering
     changes. Keep it to what changes. This block is the review surface. -->

**Before**

```cue
```

**After**

```cue
```

## Catalog contract

<!-- core / catalogs/* versions required; whether a pin must move first (`cue mod get` and
     `cue mod tidy` inside the module); any catalog member this change needs that does not
     exist yet (that is a change of the catalog, not a k8s-* passthrough here). -->

## Impact

<!-- Module directories touched and release class per module (feat: / fix: / feat!:); whether
     any path major moves; what an operator running the module has to do. -->
