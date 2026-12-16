`kubectl` is only an HTTP client. Everything it does is a request to the API server:

```text
kubectl version   ══   curl https://<api-server>:6443/version
```

The server uses TLS with the cluster's own CA, so curl needs to be told to trust it: `--cacert /etc/kubernetes/pki/ca.crt`. Try without it once, and read the error.
