Two different questions:

```text
requests   what the scheduler reserves    "find me a node with this much free"
limits     what the kubelet enforces      CPU over it: slowed down
                                          memory over it: killed (OOMKilled)
```
