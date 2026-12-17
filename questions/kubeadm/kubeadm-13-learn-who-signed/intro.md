Every component talks TLS, and believes another component **only if a CA it trusts signed that certificate**. kubeadm creates more than one CA:

```text
        ca.crt  "kubernetes"                etcd/ca.crt  "etcd-ca"
           │ signs                              │ signs
     ┌─────┴──────────┐                   ┌─────┴──────┐
 apiserver.crt   apiserver-kubelet-    etcd/server   etcd/peer
 (serving)        client.crt
```

etcd holds all your data, so it gets a CA of its own. A certificate that is perfectly valid for the API server is worth nothing at etcd's door.

To read a certificate: `openssl x509 -noout -subject -issuer -in FILE`. **subject** = who it is, **issuer** = who signed it.
