One Ingress can hold several hosts. Each entry under `rules` is its own little routing table:

```text
shop.example.com  ──▶  Service shop
blog.example.com  ──▶  Service blog
```
