# Add a subchart to a chart

The webshop chart in `/course/15/webshop` needs an optional cache. A chart for the cache already exists in `/course/15/cache`.

1. Add chart `cache` version `0.2.0` as a dependency of `webshop`, loaded from the local path `file://../cache`
2. The dependency must only be enabled when the value `cache.enabled` is `true`. It must be **off by default**
3. Download the dependency into the chart
4. Install the chart as Release `webshop` in Namespace `webshop`, with the cache enabled. The Namespace does not exist yet

<details>
<summary>Hint 1</summary>

Dependencies are declared in `Chart.yaml`. A `condition` whose value does not exist counts as enabled.

</details>

<details>
<summary>Hint 2</summary>

Add `dependencies:` with `name`, `version`, `repository` and `condition`, set the default in `values.yaml`, then run `helm dependency update ./webshop`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/15
cat >> webshop/Chart.yaml <<EOF
dependencies:
  - name: cache
    version: 0.2.0
    repository: file://../cache
    condition: cache.enabled
EOF
cat >> webshop/values.yaml <<EOF
cache:
  enabled: false
EOF

helm dependency update ./webshop
ls webshop/charts

helm template webshop ./webshop                          # no cache
helm template webshop ./webshop --set cache.enabled=true # with cache

helm install webshop ./webshop -n webshop --create-namespace --set cache.enabled=true
kubectl -n webshop get deploy
```

If a `condition` points at a value that does not exist, the dependency is **enabled**. That is why `cache.enabled: false` has to be in `values.yaml`.

</details>
