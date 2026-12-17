# Upgrade a production release

Team Orion runs their web app as Helm Release `orion-web` in Namespace `team-orion`. It was installed from `podinfo/podinfo` with several custom values by a colleague who has since left.

1. Upgrade the Release to chart version `6.7.1`
2. Scale it to `3` replicas through Helm
3. All other custom values of the Release must stay exactly as they are

<details>
<summary>Hint 1</summary>

Look at what is already configured first. By default, an upgrade with `--set` does not keep the values of the previous revision.

</details>

<details>
<summary>Hint 2</summary>

`helm get values` to look. Then `helm upgrade ... --reuse-values --set replicaCount=3`

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n team-orion
helm get values orion-web -n team-orion        # look before you touch it

helm upgrade orion-web podinfo/podinfo -n team-orion --version 6.7.1 \
  --reuse-values --set replicaCount=3

helm get values orion-web -n team-orion
kubectl -n team-orion get deploy
```

With only `--set replicaCount=3` and no `--reuse-values`, all the other custom values would be reset to the chart defaults.

</details>
