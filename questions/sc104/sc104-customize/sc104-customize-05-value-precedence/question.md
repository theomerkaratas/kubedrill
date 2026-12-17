# Combine two values files and an override

Render the chart `/course/sc104/customize/5/hello` as release `shop` and save the manifests to `/course/sc104/customize/5/rendered.yaml`, using:

1. `/course/sc104/customize/5/base.yaml`
2. `/course/sc104/customize/5/prod.yaml` on top of it
3. and, on top of both, the message `launch day`, without editing any file

<details>
<summary>Hint</summary>

`helm template shop <chart> -f a.yaml -f b.yaml --set ... > file`

</details>

<details>
<summary>Show solution</summary>

```bash
helm template shop /course/sc104/customize/5/hello -f /course/sc104/customize/5/base.yaml -f /course/sc104/customize/5/prod.yaml --set message='launch day' > /course/sc104/customize/5/rendered.yaml
```

</details>
