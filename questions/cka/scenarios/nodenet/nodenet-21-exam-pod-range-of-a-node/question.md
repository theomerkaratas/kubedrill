# Pod range of a node

Write the Pod CIDR that is assigned to node `cka-worker` to `/course/nodenet-21/cidr`.

<details>
<summary>Hint</summary>

It is in the Node's spec.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.spec.podCIDR}' > /course/nodenet-21/cidr
```

</details>
