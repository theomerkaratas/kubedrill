# Collect information for an audit

An auditor needs information about Helm Release `billing` in Namespace `finance`.

1. Save the **user-supplied** values of the current revision as YAML to `/course/7/values.yaml`. Chart defaults must not be included
2. Save the Kubernetes manifests of the current revision to `/course/7/manifest.yaml`
3. Write the **chart version** that was used in revision `1` to `/course/7/first-version.txt`. Only the version number, for example `1.2.3`

<details>
<summary>Hint 1</summary>

All three answers come from the Release itself: two from `helm get`, one from its history.

</details>

<details>
<summary>Hint 2</summary>

`helm get values ... -o yaml`, `helm get manifest ...`, and the `CHART` column of `helm history ...`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values billing -n finance -o yaml > /course/7/values.yaml
helm get manifest billing -n finance > /course/7/manifest.yaml

helm history billing -n finance        # CHART column of revision 1
echo 6.7.0 > /course/7/first-version.txt
```

`helm get values --all` would include the chart defaults. `-o yaml` leaves out the `USER-SUPPLIED VALUES:` header line.

</details>
