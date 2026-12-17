Adding tls=SECRET to the rule creates the tls section.

```text
kubectl create ingress NAME --rule="HOST/*=SVC:PORT,tls=SECRET"
```
