When someone says "api.example.com is broken", the first question is which object is even responsible:

```text
kubectl get ingress -n NS        the HOSTS column answers it
```
