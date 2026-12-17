# Errors from one container of many

Pod `checkout` in Namespace `d-pay` has three containers. One of them logs payment failures.

1. Write the name of that container into `/course/sim-d/5/container`
2. Write only the lines of its log that contain `ERROR` into `/course/sim-d/5/errors`

<details>
<summary>Hint</summary>

`kubectl logs <pod> -c <container>`, or `--all-containers --prefix` to find it.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n d-pay wait --for=condition=Ready pod/checkout --timeout=120s
sleep 2
echo gateway > /course/sim-d/5/container
kubectl -n d-pay logs checkout -c gateway | grep ERROR > /course/sim-d/5/errors
```

</details>
