# Alias for an external database

Applications in Namespace `dx-crm` should reach their database as `crm-db`, but the database runs outside the cluster at `pg.example.internal`. Create the Service for that. No proxying, no IPs.

<details>
<summary>Hint</summary>

One Service type is nothing but a CNAME.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n dx-crm create service externalname crm-db --external-name pg.example.internal
```

</details>
