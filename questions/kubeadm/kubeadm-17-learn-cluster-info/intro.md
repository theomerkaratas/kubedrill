A chicken and egg problem: a new machine wants to join. To talk safely to the API server it needs the cluster's CA certificate. But it isn't a member yet, so it can't ask for anything.

kubeadm solves it with one deliberately **public** ConfigMap:

```text
new node                                API server
   │  GET kube-public/cluster-info  ──▶   no login needed
   │  ◀── server address + CA cert
   │
   │  does the CA match --discovery-token-ca-cert-hash ?   "are YOU real?"
   │  here is my bootstrap --token                    ──▶  "am I allowed?"
```

That is why a join command has both: the **hash** protects the node from a fake cluster, the **token** protects the cluster from a fake node.
