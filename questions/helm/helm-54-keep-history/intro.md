Normally `helm uninstall` deletes the objects **and** the release record. You can keep the record:

```text
helm uninstall NAME --keep-history
helm list --uninstalled
```
