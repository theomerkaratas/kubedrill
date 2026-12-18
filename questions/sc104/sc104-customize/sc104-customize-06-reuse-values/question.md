# Upgrade without losing earlier values

Release `web` of the chart in `/course/sc104/customize/6/hello` is installed in Namespace `sc104-customize-6` with `message=blue`. Upgrade the release to **2 replicas**. The message must stay `blue`, and you must not type it again.

<details>
<summary>Hint</summary>

`helm get values web -n sc104-customize-6` shows what was set. `helm upgrade --help` has the flag you need.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade web /course/sc104/customize/6/hello -n sc104-customize-6 --reuse-values --set replicas=2
helm get values web -n sc104-customize-6
```

</details>
