# Route a hostname to a Service

Create an Ingress `shop` in Namespace `ig01` which routes host `shop.example.com`, path `/`, to Service `shop` port `80`.

<details>
<summary>Hint 1</summary>

`kubectl create ingress --help` has examples.

</details>

<details>
<summary>Hint 2</summary>

`--rule="shop.example.com/*=shop:80"`, where `*` means prefix match.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ig01 create ingress shop --rule='shop.example.com/*=shop:80'
```

One `kubectl create ingress` is much faster than writing the nested YAML by hand.

</details>
