Paths in a kustomization are relative to **the directory of that kustomization.yaml**, not to where you run the command.

```text
project/app/
project/envs/prod/kustomization.yaml   ──▶  ../../app
```
