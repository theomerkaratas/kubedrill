# Why generated ConfigMaps have weird names

`/course/k44` is already deployed in Namespace `k44`. It generates ConfigMap `theme` with `COLOR=blue`.

1. Look at the ConfigMaps and the Pod. Note the suffix in the name
2. Change `COLOR` to `green` in `kustomization.yaml` and apply again
3. Look again. How many `theme-...` ConfigMaps are there now? Was the Pod replaced, although you never restarted anything?
4. Confirm that the new Pod really sees `green`

<details>
<summary>Hint 1</summary>

`kubectl -n k44 get configmaps,pods`

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n k44 exec deploy/web -- printenv COLOR`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k44
kubectl -n k44 get configmaps,pods
sed -i 's/COLOR=blue/COLOR=green/' kustomization.yaml
kubectl apply -k .
kubectl -n k44 rollout status deploy/web --timeout=120s

kubectl -n k44 get configmaps,pods
kubectl -n k44 exec deploy/web -- printenv COLOR
```

There are two `theme-...` ConfigMaps now. The Deployment was rewritten to point at the new one, that changed the Pod template, and a changed Pod template always means new Pods.

</details>
