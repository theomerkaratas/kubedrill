# Attach a route to a shared Gateway

The platform team runs Gateway `public` in Namespace `travel`. Create an HTTPRoute named `bookings` in the same Namespace which:

- attaches to Gateway `public`
- matches host `travel.example.test` and path prefix `/bookings`
- forwards to Service `bookings` on port `8080`

No controller runs in this lab, so only the resource is checked.

**Constraints**
- Do **not** modify Gateway `public`

<details>
<summary>Hint</summary>

The Gateway API docs page "HTTP routing" has an example you can adapt.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: bookings
  namespace: travel
spec:
  parentRefs:
    - name: public
  hostnames: [travel.example.test]
  rules:
    - matches:
        - path: {type: PathPrefix, value: /bookings}
      backendRefs:
        - name: bookings
          port: 8080
EOF
```

</details>
