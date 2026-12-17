A `podSelector` under `from`, without a `namespaceSelector`, only looks in the **policy's own Namespace**.

```text
from:
- podSelector: {}     every Pod in this Namespace, no Pod from another
```
