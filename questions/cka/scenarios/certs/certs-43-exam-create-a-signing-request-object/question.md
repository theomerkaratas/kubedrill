# Create a signing request object

User `selin` generated a key and the request `/course/certs-43/selin.csr`. Create the CertificateSigningRequest `cx-selin` for it: client authentication, signer `kubernetes.io/kube-apiserver-client`, certificate lifetime `86400` seconds. **Don't approve it.**

<details>
<summary>Hint</summary>

`spec.expirationSeconds`, and the request has to be base64 on one line.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata: {name: cx-selin}
spec:
  request: $(base64 -w0 < /course/certs-43/selin.csr)
  signerName: kubernetes.io/kube-apiserver-client
  expirationSeconds: 86400
  usages: [client auth]
EOF
```

</details>
