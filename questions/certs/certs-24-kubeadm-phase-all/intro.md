`all` runs every certs phase. The result is worth knowing by heart:

```text
pki/
  ca.crt                         signs apiserver, apiserver-kubelet-client
  apiserver.crt                  what the API server serves
  apiserver-kubelet-client.crt   API server  ──▶  kubelet
  apiserver-etcd-client.crt      API server  ──▶  etcd
  front-proxy-ca.crt             signs front-proxy-client
  sa.key / sa.pub                signs ServiceAccount tokens (no certificate)
  etcd/ca.crt                    signs everything for etcd
```
