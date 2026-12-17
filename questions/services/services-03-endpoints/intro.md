A Service doesn't know Pods directly. Kubernetes keeps a list of the **ready** Pod IPs that match its selector, in an **EndpointSlice**.

```text
kubectl get endpointslices -l kubernetes.io/service-name=web
```

No addresses in there means no traffic, however healthy the Service looks.
