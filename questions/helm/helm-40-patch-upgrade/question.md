# Security patches only

Release `raven-web` in Namespace `team-raven` runs chart `podinfo/podinfo` version `6.7.0`. A security fix was published for the `6.7` line.

1. Update the information Helm has about the `podinfo` repository
2. Upgrade the Release to the **newest 6.7.x** chart version. Do not go to a newer minor version
3. Keep the existing custom values

<details>
<summary>Hint 1</summary>

`--version` doesn't need an exact number. It also accepts a constraint.

</details>

<details>
<summary>Hint 2</summary>

`--version '~6.7.0'` means the newest `6.7.x`. Don't forget `--reuse-values`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm repo update podinfo
helm search repo podinfo/podinfo --version '~6.7.0'

helm get values raven-web -n team-raven

helm upgrade raven-web podinfo/podinfo -n team-raven --version '~6.7.0' --reuse-values
helm list -n team-raven
```

`--version` accepts a constraint as well as an exact version. `~6.7.0` means the newest `6.7.x`.

</details>
