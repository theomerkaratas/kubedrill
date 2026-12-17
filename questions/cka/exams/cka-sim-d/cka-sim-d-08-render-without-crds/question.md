# Render a chart without its CRDs

The GitOps team wants to review a controller before it is installed. Its chart is at `/course/sim-d/8/chart`. The CRDs are managed separately.

Render the chart **without installing it**, as release `deployer` for Namespace `d-gitops`, with the value `crds.install` set to `false` and `replicas` set to `3`. Save the output to `/course/sim-d/8/deployer.yaml`.

<details>
<summary>Hint</summary>

`helm template <release> <chart> -n <ns> --set ...`

</details>

<details>
<summary>Show solution</summary>

```bash
helm template deployer /course/sim-d/8/chart -n d-gitops --set crds.install=false --set replicas=3 > /course/sim-d/8/deployer.yaml
```

</details>
