The most dangerous command in this category:

```text
kubectl delete crd backups...
        └─▶ deletes the type AND every object of that type, in every Namespace
```

So you export first, then delete.
