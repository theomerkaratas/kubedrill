# Which etcd is this?

Write the image (with tag) that this cluster's etcd Pod runs to `/course/etcd/44/image.txt`.

<details>
<summary>Hint</summary>

`kubectl -n kube-system get pod -l component=etcd -o jsonpath=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get pod -l component=etcd -o jsonpath='{.items[0].spec.containers[0].image}' > /course/etcd/44/image.txt
```

</details>
