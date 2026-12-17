# Make it Guaranteed

Create Pod `steady` in Namespace `resources-8` (image `nginx:1.27-alpine`) with `100m` CPU and `96Mi` memory, so that its QoS class is `Guaranteed`.

<details>
<summary>Hint</summary>

If you set only limits, the requests are copied from them.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n resources-8 run steady --image=nginx:1.27-alpine --overrides='{"spec":{"containers":[{"name":"steady","image":"nginx:1.27-alpine","resources":{"limits":{"cpu":"100m","memory":"96Mi"}}}]}}'
```

</details>
