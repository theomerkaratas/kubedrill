# Move a release to fast disks

Release `index-api` in Namespace `team-corvus` runs `podinfo/podinfo` version `6.7.1`. Some nodes of the cluster have the label `disktype=ssd`.

Upgrade the Release through Helm, staying on the same chart version, so that:

1. Its Pods are only scheduled on nodes with label `disktype=ssd`
2. Its container requests `96Mi` of memory
3. Its existing custom values are kept

<details>
<summary>Hint 1</summary>

Both settings are ordinary chart values. Find their keys in the default values, and don't lose the values which are already set.

</details>

<details>
<summary>Hint 2</summary>

`--reuse-values --set nodeSelector.disktype=ssd --set resources.requests.memory=96Mi`, plus `--version 6.7.1`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get nodes -L disktype
helm get values index-api -n team-corvus
helm show values podinfo/podinfo --version 6.7.1 | grep -nE -A6 '^nodeSelector|^resources'

helm upgrade index-api podinfo/podinfo -n team-corvus --version 6.7.1 --reuse-values \
  --set nodeSelector.disktype=ssd --set resources.requests.memory=96Mi --wait

kubectl -n team-corvus get pods -o wide
```

Nested keys are written with dots in `--set`. For a key which contains a dot itself, escape it, for example `nodeSelector.kubernetes\.io/os=linux`.

</details>
