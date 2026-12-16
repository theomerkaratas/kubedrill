`kubeadm init` is not one big action. It is a list of **phases**, and you can run each one on its own:

```text
kubeadm init
 ├── preflight       is this machine suitable?
 ├── certs           create the CAs and certificates
 ├── kubeconfig      create admin.conf, scheduler.conf, ...
 ├── etcd            write etcd's static Pod manifest
 ├── control-plane   write the other three manifests
 ├── upload-config   save kubeadm-config into the cluster
 └── addon           install CoreDNS and kube-proxy

kubeadm init phase <name> ...
```

This is how you repair a cluster: if one file is lost, re-run the phase that makes it, not the whole init.
