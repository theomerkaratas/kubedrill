# Manifests for code review

Reviewers want to read the manifests of the chart in `/course/39/storefront` before it is installed, **one file per template**.

1. Render the chart for a Release named `web` in Namespace `team-emu` into the directory `/course/39/out`
2. Render it with `3` replicas
3. Do not install anything

<details>
<summary>Hint 1</summary>

`helm template` prints to the terminal by default, but it can also write one file per template.

</details>

<details>
<summary>Hint 2</summary>

`--output-dir <dir>`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/39
helm template web ./storefront -n team-emu --set replicaCount=3 --output-dir out

find out -type f
cat out/storefront/templates/deployment.yaml
```

Without `--output-dir`, `helm template` prints everything to stdout as one stream. With it, Helm writes `<dir>/<chart>/templates/<file>.yaml`.

</details>
