# AND or OR?

Create an HTTPRoute `admin` in Namespace `gw17`, attached to Gateway `web`, which sends requests to Service `admin` port `80` only if **both** are true: the path starts with `/admin` **and** the header `x-team: ops` is present.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

Both conditions go into the same item of `matches`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: admin, namespace: gw17}
spec:
  parentRefs: [{name: web}]
  rules:
    - matches:
        - path: {type: PathPrefix, value: /admin}
          headers: [{name: x-team, value: ops}]
      backendRefs: [{name: admin, port: 80}]
EOF
```

With a dash in front of `headers`, anyone requesting `/admin` without the header would have reached the admin Service.

</details>
