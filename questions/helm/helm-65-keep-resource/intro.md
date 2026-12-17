This annotation tells Helm to leave an object alone when the release is removed:

```text
metadata:
  annotations:
    helm.sh/resource-policy: keep
```

It has to be **in the release** before you uninstall.
