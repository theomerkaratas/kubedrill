The classic Ingress bug is not in the routing but in the reference: a wrong **Service name** or a wrong **port**.

```text
kubectl get svc                 what exists, on which port
kubectl describe ingress NAME   what the Ingress thinks
```
