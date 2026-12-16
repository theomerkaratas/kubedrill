Dev and prod are 95% the same YAML. Copying it twice means fixing every bug twice. So you split it:

```text
            base/                  what is the same everywhere
           /     \
 overlays/dev   overlays/prod      only what is different
  prefix dev-    prefix prod-
  1 replica      3 replicas
```

An overlay is just a kustomization whose `resources` points at the base. The base doesn't know the overlays exist.
