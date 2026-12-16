A realistic task: you have an Ingress and must produce the same thing in Gateway API.

```text
Ingress                      Gateway API
ingressClassName        ──▶  Gateway.spec.gatewayClassName
rules[].host            ──▶  HTTPRoute.spec.hostnames
path + pathType Prefix  ──▶  matches[].path  type PathPrefix
backend.service         ──▶  backendRefs
```
