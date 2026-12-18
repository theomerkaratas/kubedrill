# Use the chart's appVersion as the default image tag

In the chart `/course/sc104/templating/7/hello` the value `image.tag` is empty, and the Deployment renders the image as `nginx:`, which is invalid. The `appVersion` in `Chart.yaml` is `1.27-alpine`.

Change the **template** so that the image tag is `image.tag` when it is set and the `appVersion` otherwise. `helm template` must show `nginx:1.27-alpine` by default and `nginx:1.26-alpine` with `--set image.tag=1.26-alpine`.

<details>
<summary>Hint</summary>

`{{ .Values.image.tag | default .Chart.AppVersion }}`

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/{{ .Values.image.tag }}/{{ .Values.image.tag | default .Chart.AppVersion }}/' /course/sc104/templating/7/hello/templates/deployment.yaml
helm template demo /course/sc104/templating/7/hello | grep image:
helm template demo /course/sc104/templating/7/hello --set image.tag=1.26-alpine | grep image:
```

</details>
