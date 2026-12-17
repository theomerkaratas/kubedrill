# Start a new chart

A new service called `greeter` needs a Helm chart. Do not write it from scratch.

1. Generate a new chart at `/course/26/greeter` with Helm
2. Change its default values, so that it runs `2` replicas of image `nginx:1.27-alpine`
3. Make sure the chart passes `helm lint`
4. Install it as Release `greeter` in Namespace `team-echo`. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

Helm can generate a working chart skeleton for you.

</details>

<details>
<summary>Hint 2</summary>

`helm create <path>`, then edit `replicaCount` and `image.tag` in its `values.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/26
helm create greeter
grep -nE '^replicaCount|^image:|^  repository|^  tag' greeter/values.yaml

sed -i 's/^replicaCount: .*/replicaCount: 2/; s/^  tag: .*/  tag: "1.27-alpine"/' greeter/values.yaml

helm lint ./greeter
helm install greeter ./greeter -n team-echo --create-namespace
kubectl -n team-echo get deploy -o wide
```

In a chart made by `helm create`, an empty `image.tag` falls back to `appVersion` from `Chart.yaml`.

</details>
