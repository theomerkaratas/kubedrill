# Keep a client on the same Pod

Service `web` in Namespace `sv09` fronts an app that keeps sessions in memory. Make clients stick to the same Pod based on their IP, for `600` seconds.

<details>
<summary>Hint 1</summary>

`spec.sessionAffinity`

</details>

<details>
<summary>Hint 2</summary>

The timeout is `spec.sessionAffinityConfig.clientIP.timeoutSeconds`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv09 patch svc web -p '{"spec":{"sessionAffinity":"ClientIP","sessionAffinityConfig":{"clientIP":{"timeoutSeconds":600}}}}'
```

`kubectl explain service.spec.sessionAffinityConfig --recursive` is how you find such fields in the exam.

</details>
