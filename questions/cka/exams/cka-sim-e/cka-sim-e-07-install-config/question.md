# Configuration for a new cluster

Prepare `/course/sim-e/7/kubeadm.yaml` for a cluster that will be installed later. **Do not run `kubeadm init`.** It needs two documents (`kubeadm.k8s.io/v1beta4`):

- `InitConfiguration`: the API server advertises on `10.20.0.10`, port `7443`
- `ClusterConfiguration`: cluster name `warehouse`, version `v1.35.0`, Pod subnet `172.20.0.0/16`, DNS domain `warehouse.local`

`kubeadm config validate` must accept the file.

<details>
<summary>Hint</summary>

`kubeadm config print init-defaults` shows both documents.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/sim-e/7/kubeadm.yaml <<'EOF'
apiVersion: kubeadm.k8s.io/v1beta4
kind: InitConfiguration
localAPIEndpoint:
  advertiseAddress: 10.20.0.10
  bindPort: 7443
---
apiVersion: kubeadm.k8s.io/v1beta4
kind: ClusterConfiguration
clusterName: warehouse
kubernetesVersion: v1.35.0
networking:
  podSubnet: 172.20.0.0/16
  dnsDomain: warehouse.local
EOF
kubeadm config validate --config /course/sim-e/7/kubeadm.yaml
```

</details>
