# Sticky sessions

Service `cart` in Namespace `dx-cart` must send all requests from the same client IP to the same Pod, for up to `600` seconds. Change the Service.

<details>
<summary>Hint</summary>

`sessionAffinity` and `sessionAffinityConfig`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n dx-cart patch svc cart -p '{"spec":{"sessionAffinity":"ClientIP","sessionAffinityConfig":{"clientIP":{"timeoutSeconds":600}}}}'
```

</details>
