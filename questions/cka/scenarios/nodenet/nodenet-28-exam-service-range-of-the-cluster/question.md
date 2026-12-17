# Service range of the cluster

Write the Service IP range that the kube-apiserver is configured with to `/course/nodenet-28/range`.

<details>
<summary>Hint</summary>

A flag of the API server.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -oP -- '--service-cluster-ip-range=\K.*' /etc/kubernetes/manifests/kube-apiserver.yaml > /course/nodenet-28/range
```

</details>
