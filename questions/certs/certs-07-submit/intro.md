You never touch the CA key. You hand the request to Kubernetes:

```text
kind: CertificateSigningRequest
spec:
  request: <the .csr file, base64, one line>
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
```
