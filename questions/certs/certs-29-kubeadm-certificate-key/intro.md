A second control plane node needs the same CA keys as the first. kubeadm can hand them over through the cluster, **encrypted**:

```text
kubeadm certs certificate-key                      make an encryption key
kubeadm init phase upload-certs --upload-certs     upload the certs, encrypted with it
kubeadm join ... --control-plane --certificate-key <key>
```
