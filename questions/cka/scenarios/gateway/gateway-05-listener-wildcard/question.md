# A wildcard listener

Create a Gateway `apps` in Namespace `gw05`, class `kubedrill`, with a listener `apps`: HTTP on port `80`, for **all subdomains** of `apps.example.com`.

<details>
<summary>Hint 1</summary>

apiVersion is `gateway.networking.k8s.io/v1`. `kubectl explain` won't help much here, so copy the shape from the lesson or the Gateway API docs.

</details>

<details>
<summary>Hint 2</summary>

In YAML a value starting with `*` must be quoted.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: apps, namespace: gw05}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: apps, protocol: HTTP, port: 80, hostname: "*.apps.example.com"}
EOF
```

Without the quotes, YAML would read `*` as an alias and fail to parse.

</details>
