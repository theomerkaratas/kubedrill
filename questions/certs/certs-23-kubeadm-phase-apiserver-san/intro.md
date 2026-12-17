You put a load balancer in front of the API server and kubectl says:

```text
x509: certificate is valid for kubernetes, ..., not api.example.com
```

The fix is a certificate with that name in its SANs:

```text
kubeadm init phase certs apiserver --apiserver-cert-extra-sans=name1,10.1.2.3
```

kubeadm keeps the standard names and **adds** yours.
