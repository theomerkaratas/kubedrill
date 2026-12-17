`kubeadm init` is a list of small steps called **phases**, and you can run one alone:

```text
kubeadm init phase certs --help      list every certificate it can create
kubeadm init phase certs ca          only ca.crt + ca.key
        │    │     │     └ which one
        │    │     └ the group of phases
        │    └ run a single step
        └ of kubeadm init
```

By default it writes to `/etc/kubernetes/pki`. `--cert-dir` sends it somewhere else.
