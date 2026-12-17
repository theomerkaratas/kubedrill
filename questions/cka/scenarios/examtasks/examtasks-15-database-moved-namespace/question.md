# The database moved to another Namespace

The application `portal` in Namespace `crm` connects to its database using the hostname `db`. The database was moved: it is now Service `postgres` in Namespace `crm-data`.

Make the hostname `db` work again for `portal`.

**Constraints**
- Do **not** modify or recreate Deployment `portal`
- Do **not** modify or move Service `postgres`

<details>
<summary>Hint</summary>

There is a Service type which is nothing but a CNAME.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n crm create service externalname db --external-name postgres.crm-data.svc.cluster.local
```

</details>
