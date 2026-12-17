# Backend in another Namespace

An HTTPRoute in Namespace `gx-front` will send traffic to Service `catalog` in Namespace `gx-backend`, which needs the owner's permission. Create ReferenceGrant `allow-front` that permits exactly this: HTTPRoutes from `gx-front` to the Service `catalog`.

The Gateway API CRDs are installed. No controller runs, so only the resources are checked.

<details>
<summary>Hint</summary>

The ReferenceGrant lives in the Namespace of the **target**.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1beta1
kind: ReferenceGrant
metadata: {name: allow-front, namespace: gx-backend}
spec:
  from:
    - {group: gateway.networking.k8s.io, kind: HTTPRoute, namespace: gx-front}
  to:
    - {group: "", kind: Service, name: catalog}
EOF
```

</details>
