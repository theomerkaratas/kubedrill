# Package with a CI version

Package the chart in `/course/sc104/publish/5/hello` into `/course/sc104/publish/5/dist` as chart version `2.3.0` with app version `7.1`.

**Do not edit `Chart.yaml`**, it must keep version `0.1.0`.

<details>
<summary>Hint</summary>

`helm package --help`

</details>

<details>
<summary>Show solution</summary>

```bash
helm package /course/sc104/publish/5/hello --version 2.3.0 --app-version 7.1 -d /course/sc104/publish/5/dist
```

</details>
