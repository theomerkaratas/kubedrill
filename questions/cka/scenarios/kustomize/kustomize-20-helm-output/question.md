# Customize a vendor chart with Kustomize

You want to run `podinfo/podinfo` version `6.7.1`, but your company deploys everything with Kustomize and does not use Helm Releases. The Helm repository `podinfo` is already configured.

1. Render the chart for a release name of `vendor`, **without its test Pods**, to `/course/k20/base/podinfo.yaml`
2. Create a Kustomize base in `/course/k20/base` which contains that file
3. Create an overlay in `/course/k20/overlays/prod` which uses the base, deploys into the existing Namespace `k-vendor`, runs `2` replicas and adds the label `owner: platform`
4. Deploy the overlay. There must be no Helm Release

<details>
<summary>Hint 1</summary>

Kustomize only needs plain YAML, and Helm has a command which turns a chart into plain YAML.

</details>

<details>
<summary>Hint 2</summary>

`helm template vendor podinfo/podinfo --version 6.7.1 --skip-tests > base/podinfo.yaml`, then a base and an overlay as usual.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/k20/base /course/k20/overlays/prod && cd /course/k20

helm template vendor podinfo/podinfo --version 6.7.1 --skip-tests > base/podinfo.yaml
cat > base/kustomization.yaml <<EOF
resources:
  - podinfo.yaml
EOF

cat > overlays/prod/kustomization.yaml <<EOF
resources:
  - ../../base
namespace: k-vendor
replicas:
  - name: vendor-podinfo
    count: 2
labels:
  - pairs:
      owner: platform
EOF

kubectl apply -k overlays/prod
kubectl -n k-vendor get deploy,svc --show-labels
helm list -A
```

`helm template` turns a chart into plain YAML, and plain YAML is all Kustomize needs. The test Pods of a chart are Helm hooks. Without `--skip-tests` they would be applied as ordinary Pods.

</details>
