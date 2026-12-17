# What is the IP of this node?

Write the **internal IP** of node `cka-control-plane` into `/course/nn01/ip.txt`.

<details>
<summary>Hint 1</summary>

`-o wide`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-control-plane -o jsonpath='{.status.addresses[?(@.type=="InternalIP")].address}' > /course/nn01/ip.txt
```

This is the address the other nodes use to reach it.

</details>
