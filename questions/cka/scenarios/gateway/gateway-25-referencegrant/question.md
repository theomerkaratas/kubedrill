# Allow a route to use a Service elsewhere

Routes from Namespace `default` should be allowed to use Services in Namespace `gw25`. Create a ReferenceGrant `from-default` **in Namespace `gw25`** which allows HTTPRoutes from `default` to reference Services.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

apiVersion is `gateway.networking.k8s.io/v1beta1` for this one.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1beta1
kind: ReferenceGrant
metadata: {name: from-default, namespace: gw25}
spec:
  from:
    - {group: gateway.networking.k8s.io, kind: HTTPRoute, namespace: default}
  to:
    - {group: "", kind: Service}
EOF
```

The direction matters: it is created by the side that is being referenced, as a form of consent.

</details>
