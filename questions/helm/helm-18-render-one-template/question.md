# Render a single resource

The network team wants to review one thing before podinfo is allowed into the cluster: the Service. They do not want to read the rest of the chart.

1. Render **only the Service** of chart `podinfo/podinfo` version `6.7.1`, for a Release named `preview` in Namespace `dmz`
2. The Service must be of type `NodePort` with node port `32080`
3. Save the result to `/course/18/service.yaml`
4. Do not install anything

<details>
<summary>Hint 1</summary>

`helm template` normally prints every file of the chart. It has a flag to limit the output to one.

</details>

<details>
<summary>Hint 2</summary>

`helm template <name> <chart> --show-only templates/service.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
# See which template files the chart has
helm pull podinfo/podinfo --version 6.7.1 --untar --untardir /tmp/podinfo-src
ls /tmp/podinfo-src/podinfo/templates
rm -rf /tmp/podinfo-src

helm template preview podinfo/podinfo --version 6.7.1 -n dmz \
  --show-only templates/service.yaml \
  --set service.type=NodePort --set service.nodePort=32080 > /course/18/service.yaml

cat /course/18/service.yaml
```

`helm template` renders locally and creates nothing. `--show-only` (short: `-s`) limits the output to the given template file.

</details>
