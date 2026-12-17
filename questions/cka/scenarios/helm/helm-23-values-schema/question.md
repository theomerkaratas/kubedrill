# The chart rejects the values

A developer wants the chart in `/course/23/quota-api` installed with their values file `/course/23/values.yaml`, but Helm refuses to do it.

1. Find out why the values are rejected
2. Fix the values file. They want `2` replicas in the production environment
3. Do not modify the chart
4. Install the chart as Release `quota-api` in Namespace `team-crux`, using the fixed file. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

Look at what else is in the chart directory besides `values.yaml`. Something there defines which values are allowed.

</details>

<details>
<summary>Hint 2</summary>

Read `values.schema.json`: check the expected **type** of `replicaCount` and the allowed **values** of `environment`. `helm lint <chart> -f values.yaml` tests your fix.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/23
helm lint ./quota-api -f values.yaml || true
cat quota-api/values.schema.json
```

There are two problems: `replicaCount` is a string but must be an integer, and `environment` only allows `dev`, `staging` or `prod`.

```bash
sed -i 's/^replicaCount: .*/replicaCount: 2/; s/^environment: .*/environment: prod/' values.yaml

helm lint ./quota-api -f values.yaml
helm install quota-api ./quota-api -n team-crux --create-namespace -f values.yaml
```

If a chart contains `values.schema.json`, Helm validates the final values against it on `install`, `upgrade`, `lint` and `template`.

</details>
