```text
podAntiAffinity: "do not put me on a node that already runs a Pod like THIS"
topologyKey: kubernetes.io/hostname     ◀── what counts as "the same place"
```
