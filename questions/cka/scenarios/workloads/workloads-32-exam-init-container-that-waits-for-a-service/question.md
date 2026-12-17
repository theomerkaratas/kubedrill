# Init container that waits for a Service

Deployment `shop` in Namespace `wx-shop` must not start before the Service `inventory` in the same Namespace resolves in DNS. Add an init container `wait-inventory` (image `busybox:1.36`) that waits for it. Then create the Service `inventory` (ClusterIP, port 80) and confirm that `shop` becomes ready.

<details>
<summary>Hint</summary>

`until nslookup inventory.wx-shop.svc.cluster.local; do sleep 2; done`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n wx-shop patch deploy shop -p '{"spec":{"template":{"spec":{"initContainers":[{"name":"wait-inventory","image":"busybox:1.36","command":["sh","-c","until nslookup inventory.wx-shop.svc.cluster.local; do sleep 2; done"]}]}}}}'
kubectl -n wx-shop create service clusterip inventory --tcp=80:80
kubectl -n wx-shop rollout status deploy shop --timeout=180s
```

</details>
