# Install a chart with custom values

A chart is in `/course/ckad/helm-install/hello`. Install it as release `site` in Namespace `ckad-helm-install` with the values `replicas=2` and `message=welcome`.

<details>
<summary>Hint 1</summary>

`helm install --help` and `cat /course/ckad/helm-install/hello/values.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install site /course/ckad/helm-install/hello -n ckad-helm-install --set replicas=2 --set message=welcome
```

Check it with `helm list -n ckad-helm-install` and `helm get values site -n ckad-helm-install`.

</details>
