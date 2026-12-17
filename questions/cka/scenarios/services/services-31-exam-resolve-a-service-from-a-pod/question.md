# Resolve a Service from a Pod

Start a temporary Pod in Namespace `dx-dns` with image `busybox:1.36` and use it to resolve `kubernetes.default.svc.cluster.local`. Write the output of the lookup to `/course/services-31/lookup`.

<details>
<summary>Hint</summary>

`kubectl run --rm -i --restart=Never`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n dx-dns run probe --image=busybox:1.36 --restart=Never -- nslookup kubernetes.default.svc.cluster.local
kubectl -n dx-dns wait --for=jsonpath='{.status.phase}'=Succeeded pod/probe --timeout=90s
kubectl -n dx-dns logs probe > /course/services-31/lookup
```

</details>
