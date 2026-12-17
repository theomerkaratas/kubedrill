# Which controller handles this?

1. Create an IngressClass `kubedrill-internal` with controller `example.com/internal`
2. Create an Ingress `admin` in Namespace `ig05` which uses that class and routes `admin.example.com` (prefix `/`) to Service `admin` port `80`

<details>
<summary>Hint 1</summary>

IngressClass is a small cluster-scoped object. See the docs.

</details>

<details>
<summary>Hint 2</summary>

`kubectl create ingress` has a `--class` flag.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: IngressClass
metadata: {name: kubedrill-internal}
spec: {controller: example.com/internal}
EOF
kubectl -n ig05 create ingress admin --class=kubedrill-internal --rule='admin.example.com/*=admin:80'
```

If an Ingress has no class and there is no default class, no controller will pick it up.

</details>
