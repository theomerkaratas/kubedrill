# Never drop below full capacity

Deployment `web` in Namespace `wl04` serves a payment page. During updates there must **never be fewer Pods available than desired**, and at most **one extra** Pod may be created.

Configure its rolling update strategy accordingly.

<details>
<summary>Hint 1</summary>

It is under `spec.strategy.rollingUpdate`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n wl04 edit deploy web`, or `kubectl patch` with both fields.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wl04 patch deploy web -p '{"spec":{"strategy":{"type":"RollingUpdate","rollingUpdate":{"maxSurge":1,"maxUnavailable":0}}}}'
```

With `maxUnavailable: 0` Kubernetes has to bring a new Pod to Ready before it may remove an old one.

</details>
