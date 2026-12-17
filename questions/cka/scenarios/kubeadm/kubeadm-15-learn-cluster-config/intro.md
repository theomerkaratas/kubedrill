The person who ran `kubeadm init` made choices: Pod network range, Service network range, version. Six months later you need those values, and that person has left.

kubeadm saved them **inside the cluster**, in a ConfigMap:

```text
kube-system / kubeadm-config
  data:
    ClusterConfiguration:
      kubernetesVersion: ...
      networking:
        podSubnet:     ...   every Pod gets an IP from here
        serviceSubnet: ...   every ClusterIP comes from here
```

kubeadm reads this back itself, when a node joins and when you upgrade.
