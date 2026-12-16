A NetworkPolicy selects Pods, then lists what is **allowed**. Once a direction is listed in `policyTypes`, everything not allowed in that direction is denied.

A `namespaceSelector` matches labels, not names. But every Namespace automatically has one label with its name:

```text
kubernetes.io/metadata.name: <name>
```
