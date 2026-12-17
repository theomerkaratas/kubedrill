Somebody deleted `admin.conf`. As long as `ca.crt` and `ca.key` exist, nothing is lost:

```text
kubeadm init phase kubeconfig admin
                   │          └ which file (also: scheduler, controller-manager, ...)
                   └ the kubeconfig phases

--cert-dir         where the CA is
--kubeconfig-dir   where to write the file
```
