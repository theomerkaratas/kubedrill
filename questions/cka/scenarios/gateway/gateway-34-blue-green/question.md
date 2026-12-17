# Flip blue to green

HTTPRoute `app` in Namespace `gw34` sends all traffic to Service `blue`. Green has been verified. Move **all** traffic to `green`, and keep `blue` in the route with weight `0` for a fast rollback.

<details>
<summary>Hint 1</summary>

`kubectl -n gw34 edit httproutes.gateway.networking.k8s.io app`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gw34 patch httproutes.gateway.networking.k8s.io app --type=json -p '[{"op":"replace","path":"/spec/rules/0/backendRefs/0/weight","value":0},{"op":"replace","path":"/spec/rules/0/backendRefs/1/weight","value":100}]'
```

Rolling back is the same edit in the other direction.

</details>
