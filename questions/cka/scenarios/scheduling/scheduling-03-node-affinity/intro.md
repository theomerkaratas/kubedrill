`nodeSelector` can only say "equals". **Node affinity** can say "is one of", "is not", "exists".

```text
requiredDuringScheduling...   must match, else Pending
preferredDuringScheduling...  nice to have

- key: kubedrill.io/zone
  operator: In
  values: [a, b]              zone a OR zone b
```
