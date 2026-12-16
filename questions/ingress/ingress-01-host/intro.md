An **Ingress** is a set of HTTP routing rules. An **ingress controller** (nginx, Traefik, ...) reads them and does the routing.

```text
shop.example.com/  ──▶  controller  ──▶  Service shop:80
                        reads the Ingress
```

This lab has no controller, so you write and inspect the rules; no traffic flows.
