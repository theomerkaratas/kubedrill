# Finish a canary release

HTTPRoute `shop` in `gateway-60` sends 90% to `shop-old` and 10% to `shop-new`. The canary is good: send **100%** to `shop-new` and 0% to `shop-old`, keeping both backends in the route. Only the object is checked.

<details>
<summary>Hint</summary>

Edit the two `weight` fields.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gateway-60 patch httproutes.gateway.networking.k8s.io shop --type=json -p '[{"op":"replace","path":"/spec/rules/0/backendRefs/0/weight","value":0},{"op":"replace","path":"/spec/rules/0/backendRefs/1/weight","value":100}]'
```

</details>
