After an install there are **two copies** of the truth:

```text
 helm get manifest         kubectl get deploy -o yaml
 ─────────────────         ──────────────────────────
 what Helm applied         what is in the cluster now
 (stored in the Secret)    (anyone can have changed it)
```

Helm doesn't watch the cluster. If a colleague runs `kubectl set image` during an incident, Helm will keep showing the old image as if nothing happened. This gap is called **drift**, and comparing the two is how you find it.
