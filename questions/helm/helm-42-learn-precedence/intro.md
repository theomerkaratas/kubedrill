The same key can be set in several places. Helm merges them in a fixed order, and **the later one wins**:

```text
 weakest   values.yaml of the chart
    │      -f first.yaml
    │      -f second.yaml        later -f beats earlier -f
    ▼
strongest  --set key=value       --set beats every file
```

It merges **key by key**. If `second.yaml` only mentions `replicas`, then `message` from `first.yaml` survives.

Example: chart says `replicas: 1`, first file says `2`, second says `3`, and you add `--set replicas=4`. You get 4.
