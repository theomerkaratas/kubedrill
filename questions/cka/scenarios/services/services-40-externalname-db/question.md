# A database outside

Pods in `services-40` should reach `db.prod.kubedrill.example` under the short name `db`. Create the Service for that.

<details>
<summary>Hint</summary>

`kubectl create service externalname`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-40 create service externalname db --external-name=db.prod.kubedrill.example
```

</details>
