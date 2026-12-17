# The address of the worker

Write the InternalIP of node `cka-worker` to `/course/nodenet/32/ip.txt`.

<details>
<summary>Hint</summary>

`kubectl get node -o wide`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.addresses[?(@.type=="InternalIP")].address}' > /course/nodenet/32/ip.txt
```

</details>
