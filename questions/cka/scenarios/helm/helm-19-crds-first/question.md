# Install a chart without its CRDs

The chart in `/course/19/backup-operator` ships a CustomResourceDefinition. In your company, CRDs are reviewed and applied by hand, and Helm is not allowed to install them.

1. Use Helm to save the CRDs of the chart to `/course/19/crds.yaml`
2. Create the CRDs from that file with `kubectl`
3. Install the chart as Release `backup-operator` in Namespace `backup`, telling Helm **not** to install CRDs. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

`helm show` can print the CRDs of a chart, and `helm install` has a flag for leaving them out.

</details>

<details>
<summary>Hint 2</summary>

`helm show crds <chart> > crds.yaml`, `kubectl apply -f crds.yaml`, then `helm install ... --skip-crds`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/19
helm show crds ./backup-operator > crds.yaml
cat crds.yaml

kubectl apply -f crds.yaml
kubectl wait --for=condition=Established crd/backupjobs.lab.example.com --timeout=60s

helm install backup-operator ./backup-operator -n backup --create-namespace --skip-crds
kubectl -n backup get deploy
```

Helm installs everything in the `crds/` directory of a chart on the first install, unless you pass `--skip-crds`. It never upgrades or deletes those CRDs afterwards, which is one reason teams manage them separately.

</details>
