# The domain has changed

The company moved from `example.org` to `example.io`. Change Ingress `site` in Namespace `ig13` so it serves `www.example.io`.

<details>
<summary>Hint 1</summary>

`kubectl edit`, or a JSON patch on `/spec/rules/0/host`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig13 patch ingress site --type=json -p '[{"op":"replace","path":"/spec/rules/0/host","value":"www.example.io"}]'
```

If the Ingress had a `tls` section, the host would need changing there too.

</details>
