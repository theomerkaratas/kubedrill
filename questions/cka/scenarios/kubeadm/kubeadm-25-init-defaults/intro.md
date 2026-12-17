You do not write a kubeadm configuration from memory:

```text
kubeadm config print init-defaults > init.yaml
edit, then:  kubeadm init --config init.yaml
```
