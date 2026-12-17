**Gateway API** is the successor of Ingress. It splits one object into three, because different people own different parts:

```text
GatewayClass   which implementation      (infrastructure provider)
   └─ Gateway      ports, TLS, hostnames     (cluster operator)
        └─ HTTPRoute   paths ──▶ Services        (application team)
```

This lab has the resource types but no controller, so you write and inspect objects.
