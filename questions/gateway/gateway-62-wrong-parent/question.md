# A route attached to nothing

HTTPRoute `mail` in `gateway-62` is never picked up. Exactly one Gateway exists in the Namespace. Attach the route to it. Only the object is checked.

<details>
<summary>Hint</summary>

`kubectl get gateways.gateway.networking.k8s.io -n gateway-62`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gateway-62 patch httproutes.gateway.networking.k8s.io mail --type=merge -p '{"spec":{"parentRefs":[{"name":"public-gw"}]}}'
```

</details>
