You don't have to read Pod after Pod. `-l` takes a label selector:

```text
kubectl logs -l app=web --prefix
                        └── prints which Pod each line came from
```
