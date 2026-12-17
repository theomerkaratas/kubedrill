# Which range does the worker hand out?

Write the Pod CIDR assigned to node `cka-worker` to `/course/nodenet/37/podcidr.txt`.

<details>
<summary>Hint</summary>

`.spec.podCIDR`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.spec.podCIDR}' > /course/nodenet/37/podcidr.txt
```

</details>
