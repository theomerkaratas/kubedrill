# Upgrade and keep the values

Release `shop` in Namespace `helm-104` was installed with `message=summer-sale`. Upgrade it to `3` replicas **without losing** that message. The chart is in `/course/helm/104/chart`.

<details>
<summary>Hint</summary>

`--reuse-values`

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade shop /course/helm/104/chart -n helm-104 --reuse-values --set replicas=3
```

</details>
