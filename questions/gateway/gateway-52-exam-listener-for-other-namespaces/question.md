# Listener for other Namespaces

Gateway `edge` in Namespace `gx-infra` only accepts routes from its own Namespace. Change listener `http` so that routes from Namespaces labelled `expose=public` can attach.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

`allowedRoutes.namespaces.from: Selector`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gx-infra patch gateways.gateway.networking.k8s.io edge --type=json -p '[{"op":"replace","path":"/spec/listeners/0/allowedRoutes","value":{"namespaces":{"from":"Selector","selector":{"matchLabels":{"expose":"public"}}}}}]'
```

</details>
