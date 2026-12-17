With default deny in **both** directions, one connection needs two permissions:

```text
client ── egress rule on client ──▶  ── ingress rule on api ──▶ api
```

Missing either one gives the same symptom: a timeout.
