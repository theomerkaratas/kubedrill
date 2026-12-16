# Who implements this GatewayClass?

A GatewayClass called `kubedrill` already exists. Write its **controllerName** into `/course/gw02/controller.txt`.

<details>
<summary>Hint 1</summary>

It is cluster-scoped, so no `-n`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl get gatewayclass kubedrill -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get gatewayclass kubedrill -o jsonpath='{.spec.controllerName}' > /course/gw02/controller.txt
```

If a Gateway never becomes ready, this is an early question: is that controller even installed?

</details>
