# Upgrade a release to a given chart version

Release `crystal-web` runs in Namespace `l-crystal` from chart version `1.2.0`. New chart packages were delivered into `/course/sim-l/7/charts/`.

Upgrade the release to chart version `1.3.4` and set the replica count to `3` (the value is called `replicas`).

<details>
<summary>Hint</summary>

`ls` the directory and `helm show chart <file>`. `helm upgrade` accepts a `.tgz` file and `--set`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade crystal-web /course/sim-l/7/charts/crystal-1.3.4.tgz -n l-crystal --set replicas=3
kubectl -n l-crystal rollout status deployment crystal-web --timeout=240s
```

</details>
