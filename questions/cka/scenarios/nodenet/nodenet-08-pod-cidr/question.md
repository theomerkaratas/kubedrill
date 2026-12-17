# Which Pod IPs belong to this node?

Write the **Pod CIDR of node `cka-worker`** into `/course/nn08/cidr.txt`.

<details>
<summary>Hint 1</summary>

`kubectl get node cka-worker -o jsonpath='{.spec.podCIDR}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.spec.podCIDR}' > /course/nn08/cidr.txt
```

If you know a Pod's IP, this tells you which node it is on.

</details>
