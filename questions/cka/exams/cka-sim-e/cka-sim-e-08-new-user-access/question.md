# A certificate and permissions for a new hire

A new colleague, `maya`, has generated a key and a certificate signing request. The CSR file is at `/course/sim-e/8/maya.csr`.

1. Create a CertificateSigningRequest `e-maya` for it (signer `kubernetes.io/kube-apiserver-client`, usage `client auth`) and approve it
2. Save the issued certificate, decoded, to `/course/sim-e/8/maya.crt`
3. Create Role `developer` and RoleBinding `developer` in Namespace `e-apps`, so that user `maya` can `get`, `list` and `create` Deployments there

<details>
<summary>Hint</summary>

Search "certificate signing request" in the docs. The `request` field is the CSR file, base64-encoded on one line.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: e-maya
spec:
  request: $(base64 -w0 < /course/sim-e/8/maya.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: ["client auth"]
EOF
kubectl certificate approve e-maya
for i in $(seq 30); do
  crt=$(kubectl get csr e-maya -o jsonpath='{.status.certificate}')
  [ -n "$crt" ] && break
  sleep 2
done
echo "$crt" | base64 -d > /course/sim-e/8/maya.crt
kubectl -n e-apps create role developer --verb=get,list,create --resource=deployments.apps
kubectl -n e-apps create rolebinding developer --role=developer --user=maya
```

</details>
