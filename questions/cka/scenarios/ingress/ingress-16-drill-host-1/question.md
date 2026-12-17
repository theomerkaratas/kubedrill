# Drill: Create an Ingress (1/5)

In Namespace `drins16` create an Ingress `shop` that routes host `shop.example.com`, path prefix `/`, to Service `shop-svc` on port `80`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drins16 create ingress shop --rule="shop.example.com/*=shop-svc:80"
```

Try the next repetition without looking at the solution.

</details>
