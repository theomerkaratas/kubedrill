In a real cluster there are dozens of routes. `custom-columns` turns them into an overview:

```text
kubectl get httproutes -o custom-columns=NAME:.metadata.name,HOSTS:.spec.hostnames
```
