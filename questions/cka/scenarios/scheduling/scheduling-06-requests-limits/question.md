# Requests and limits

Deployment `web` in Namespace `sc06` has no resource settings. Give its container:

- requests: `100m` CPU, `64Mi` memory
- limits: `250m` CPU, `128Mi` memory

<details>
<summary>Hint 1</summary>

`kubectl set resources --help`

</details>

<details>
<summary>Hint 2</summary>

One command takes both `--requests` and `--limits`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sc06 set resources deploy/web --requests=cpu=100m,memory=64Mi --limits=cpu=250m,memory=128Mi
kubectl -n sc06 rollout status deploy/web --timeout=180s
```

With requests lower than limits, the Pod gets QoS class `Burstable`. If they were equal, it would be `Guaranteed`.

</details>
