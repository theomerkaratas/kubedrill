**Init containers** run before the app container, one after another, and each must finish successfully.

```text
init: write config  ──done──▶  app: nginx starts and finds the file
          └────── shared emptyDir ──────┘
```
