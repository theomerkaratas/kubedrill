# Cluster access for a new engineer

A new engineer, `lena`, needs access. Their key and signing request (common name `lena`) are at `/course/sim-g/5/lena.key` and `/course/sim-g/5/lena.csr`.

1. Create a CertificateSigningRequest `lena-engineer` for it, with signer `kubernetes.io/kube-apiserver-client`, and approve it
2. Create Role `engineer` in Namespace `g-dev` which allows `create`, `list`, `get`, `update` and `delete` on Pods
3. Bind the Role to user `lena`

A kubeconfig for the user is not required.

<details>
<summary>Hint</summary>

Search "CertificateSigningRequest" in the docs. `request` is the .csr file, base64-encoded without line breaks.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: lena-engineer
spec:
  request: $(base64 -w0 < /course/sim-g/5/lena.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: ["client auth"]
EOF
kubectl certificate approve lena-engineer
kubectl -n g-dev create role engineer --verb=create,list,get,update,delete --resource=pods
kubectl -n g-dev create rolebinding engineer --role=engineer --user=lena
```

</details>
