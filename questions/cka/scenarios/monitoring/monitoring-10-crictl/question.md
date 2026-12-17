# When kubectl is not enough

You are on the control plane. Without using kubectl:

1. Find the running container of `kube-scheduler`
2. Save its logs to `/course/mo10/scheduler.log`

<details>
<summary>Hint 1</summary>

`crictl ps --name kube-scheduler`

</details>

<details>
<summary>Hint 2</summary>

`crictl logs $(crictl ps -q --name kube-scheduler)` writes to stderr too, so redirect with `> file 2>&1`.

</details>

<details>
<summary>Show solution</summary>

```bash
crictl logs $(crictl ps -q --name kube-scheduler | head -1) > /course/mo10/scheduler.log 2>&1
```

This exact sequence, `crictl ps -a` and then `crictl logs`, is how you debug an API server that won't come up.

</details>
