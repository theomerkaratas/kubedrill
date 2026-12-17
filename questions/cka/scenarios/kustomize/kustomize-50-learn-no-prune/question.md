# Deleting from Git is not deleting from the cluster

`/course/k50` is deployed in Namespace `k50` with two ConfigMaps: `menu` and `christmas-banner`. Christmas is over.

1. Remove `banner.yaml` from the `resources` in the kustomization, and apply
2. **Predict first**, then look: is `christmas-banner` gone from the cluster?
3. Finish the job, so that the banner is really gone. `menu` must stay

<details>
<summary>Hint 1</summary>

`kubectl -n k50 get configmaps` after the apply.

</details>

<details>
<summary>Hint 2</summary>

What Kustomize no longer knows about, you delete yourself: `kubectl -n k50 delete configmap ...`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k50
sed -i '/banner.yaml/d' kustomization.yaml
kubectl apply -k .
kubectl -n k50 get configmaps   # still there

kubectl -n k50 delete configmap christmas-banner
```

After the apply the banner was still there, with no warning of any kind. This is one of the real differences from Helm, where an upgrade removes objects that are no longer in the chart.

</details>
