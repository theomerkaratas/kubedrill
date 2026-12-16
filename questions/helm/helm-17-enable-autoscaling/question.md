# Find the right values

Release `cetus-api` in Namespace `team-cetus` runs `podinfo/podinfo` version `6.7.0`. The team wants it to scale automatically and has heard that "the chart can do that already".

1. Save the **default values** of chart `podinfo/podinfo` version `6.7.0` to `/course/17/defaults.yaml`
2. Find out how the chart creates a HorizontalPodAutoscaler
3. Upgrade the Release so that the chart creates an HPA with a maximum of `5` replicas and a target CPU utilization of `75` percent
4. Stay on chart version `6.7.0` and keep the existing custom values

<details>
<summary>Hint 1</summary>

Helm can print everything a chart lets you configure. Search that output for the feature you need.

</details>

<details>
<summary>Hint 2</summary>

`helm show values podinfo/podinfo --version 6.7.0 | grep -A10 '^hpa:'`, then upgrade with `--reuse-values` and three `--set hpa.*` flags.

</details>

<details>
<summary>Show solution</summary>

```bash
helm show values podinfo/podinfo --version 6.7.0 > /course/17/defaults.yaml
grep -A10 '^hpa:' /course/17/defaults.yaml

helm get values cetus-api -n team-cetus

helm upgrade cetus-api podinfo/podinfo -n team-cetus --version 6.7.0 --reuse-values \
  --set hpa.enabled=true --set hpa.maxReplicas=5 --set hpa.cpu=75

kubectl -n team-cetus get hpa
```

`helm show values` answers "what can I configure?" for a chart. `helm get values` answers "what did somebody configure?" for a Release.

</details>
