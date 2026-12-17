An Ingress is a set of HTTP routing rules, read by an ingress controller. This lab has no controller, so you work on the rules themselves.

A backend can name its port instead of numbering it:

```text
service:
  name: web
  port:
    name: http
```
