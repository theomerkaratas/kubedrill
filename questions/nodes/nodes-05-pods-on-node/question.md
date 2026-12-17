# What runs on this node?

Namespace `nd05` has Pods on both nodes. Write the **name of the one that runs on `cka-worker`** into `/course/nd05/pod.txt`.

<details>
<summary>Hint 1</summary>

`--field-selector spec.nodeName=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n nd05 get pods --field-selector spec.nodeName=cka-worker -o jsonpath='{.items[0].metadata.name}' > /course/nd05/pod.txt
```

The same selector with `-A` shows everything a drain would move.

</details>
