# Prepare an Argo CD installation for review

The security team wants to review the Argo CD manifests before anything is installed. The Argo CD CRDs will be managed separately by another team.

1. Add the Helm repository `https://argoproj.github.io/argo-helm` with the name `argo`
2. Create Namespace `argocd`
3. Generate the manifests of chart `argo/argo-cd` version `7.7.3` for a Release named `argocd` in Namespace `argocd`. The output must **not** contain any CRDs
4. Save the manifests to `/course/2/argocd.yaml`

> Do **not** install the chart.

<details>
<summary>Hint 1</summary>

You want the manifests without an installation. There is a Helm command which only renders. Then check the chart's values for anything about CRDs.

</details>

<details>
<summary>Hint 2</summary>

`helm show values argo/argo-cd --version 7.7.3 | grep -A3 '^crds:'`, then `helm template ... --set <that value>=false > file`

</details>

<details>
<summary>Show solution</summary>

```bash
helm repo add argo https://argoproj.github.io/argo-helm
helm repo update argo
kubectl create namespace argocd

# Find the value that controls the CRDs
helm show values argo/argo-cd --version 7.7.3 | grep -A3 '^crds:'

helm template argocd argo/argo-cd --version 7.7.3 -n argocd \
  --set crds.install=false > /course/2/argocd.yaml

grep -c 'kind: CustomResourceDefinition' /course/2/argocd.yaml   # 0
```

In this chart the CRDs are normal templates behind the value `crds.install`, so `--skip-crds` would not remove them.

</details>
