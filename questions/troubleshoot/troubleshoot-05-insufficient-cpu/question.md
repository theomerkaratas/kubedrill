# Nobody wants this Pod

The Pod of Deployment `encoder` in Namespace `ts-video` has been `Pending` since it was created. The developer meant to request `400m` of CPU once, but the app really only needs `100m`.

Find out why it is not scheduled and fix it.

<details>
<summary>Hint 1</summary>

A Pending Pod has no logs. The reason is in its Events.

</details>

<details>
<summary>Hint 2</summary>

`400` and `400m` are very different amounts of CPU.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-video describe pods | grep -A5 Events

kubectl -n ts-video set resources deployment/encoder --requests=cpu=100m
kubectl -n ts-video rollout status deployment/encoder --timeout=150s
```

The scheduler only looks at requests, not at actual usage. `400` means 400 cores, `400m` means 0.4 cores.

</details>
