Two commands: what is allowed, then who gets it.

```text
kubectl create role R --verb=get,list --resource=pods
kubectl create rolebinding B --role=R --serviceaccount=NS:SA
```
