# DNS for Pods that are not ready yet

Headless Service `peers` in Namespace `sv13` must also publish Pods that are not ready. Change it.

<details>
<summary>Hint 1</summary>

It is a boolean in the Service spec.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n sv13 patch service peers -p '{"spec":{"publishNotReadyAddresses":true}}'
```

You will find this on the headless Services of many StatefulSets.

</details>
