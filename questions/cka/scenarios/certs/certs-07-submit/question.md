# Submit a CSR to the cluster

Create a CertificateSigningRequest named `ct07-user` from the file `/course/ct07/user.csr`, for the signer that issues API client certificates. Do not approve it.

<details>
<summary>Hint 1</summary>

`base64 -w0 user.csr` gives the value for `request`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: ct07-user
spec:
  request: $(base64 -w0 /course/ct07/user.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF
```

It now shows as `Pending` in `kubectl get csr`, until somebody with the right permission decides.

</details>
