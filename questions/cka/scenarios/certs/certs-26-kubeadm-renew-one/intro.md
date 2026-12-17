```text
kubeadm certs renew apiserver     one certificate
kubeadm certs renew all           everything from the top table
```

Renewing means: same names and SANs, **same CA**, new dates and a new serial number.

`--config` tells kubeadm which cluster configuration to use, including **where the pki directory is**.
