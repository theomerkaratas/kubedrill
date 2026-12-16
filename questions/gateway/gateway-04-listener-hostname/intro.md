A listener without `hostname` accepts any host. With it, only that one:

```text
listeners:
- name: shop
  protocol: HTTP
  port: 80
  hostname: shop.example.com
```
