# Make a dependency optional

The chart in `/course/sc104/dependencies/2/hello` always installs its `cache` dependency.

Make the dependency depend on the value `cache.enabled`, which must be `false` by default.

<details>
<summary>Hint</summary>

Add `condition:` to the dependency, and the value to the parent's `values.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/dependencies/2/hello
sed -i '/repository: file:/a\    condition: cache.enabled' Chart.yaml
printf 'cache:\n  enabled: false\n' >> values.yaml
helm dependency update .
```

</details>
