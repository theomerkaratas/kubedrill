# Inspect a chart archive

Someone handed you the chart archive in `/course/helm-96/incoming/`. Without installing it, write its default `message` value into `/course/helm-96/message` and its `appVersion` into `/course/helm-96/app-version`.

<details>
<summary>Hint</summary>

`helm show values` and `helm show chart`.

</details>

<details>
<summary>Show solution</summary>

```bash
f=$(ls /course/helm-96/incoming/*.tgz)
helm show values $f | awk '/^message:/{print $2}' > /course/helm-96/message
helm show chart $f | awk '/^appVersion:/{gsub(/"/,"",$2); print $2}' > /course/helm-96/app-version
```

</details>
