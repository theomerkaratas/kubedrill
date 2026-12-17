Pod Security is switched on with a label on the Namespace.

```text
kubectl label namespace NS pod-security.kubernetes.io/MODE=LEVEL
MODE:  enforce | warn | audit
LEVEL: privileged | baseline | restricted
```
