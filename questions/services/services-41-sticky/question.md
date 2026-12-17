# Keep clients on one Pod

Configure Service `app` in `services-41` so that requests from the same client IP go to the same Pod for up to `900` seconds.

<details>
<summary>Hint</summary>

`sessionAffinity` and `sessionAffinityConfig`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-41 patch svc app -p '{"spec":{"sessionAffinity":"ClientIP","sessionAffinityConfig":{"clientIP":{"timeoutSeconds":900}}}}'
```

</details>
