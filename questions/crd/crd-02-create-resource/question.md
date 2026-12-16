# Create a custom resource

The cluster has a type `Backup` in group `cr02.example.com`, version `v1`. Create a Backup `nightly` in Namespace `cr02` with `spec.database` set to `orders`.

<details>
<summary>Hint 1</summary>

`apiVersion: cr02.example.com/v1`

</details>

<details>
<summary>Hint 2</summary>

Then `kind: Backup` and `spec: {database: orders}`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: cr02.example.com/v1
kind: Backup
metadata: {name: nightly, namespace: cr02}
spec: {database: orders}
EOF
```

Nothing backs anything up. A CRD only stores objects; acting on them is the job of a controller, and the two together are called an operator.

</details>
