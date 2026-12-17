# ConfigMap from an env file

The file `/course/config-33/app.env` contains `KEY=value` lines. Create ConfigMap `app-env` in Namespace `cx-app` with **one key per line** of that file.

<details>
<summary>Hint</summary>

`--from-file` would create a single key. There is another flag.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cx-app create configmap app-env --from-env-file=/course/config-33/app.env
```

</details>
