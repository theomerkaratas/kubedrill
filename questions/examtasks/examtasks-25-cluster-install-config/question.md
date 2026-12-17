# Prepare a cluster installation

A second cluster will be installed next week. **Do not run `kubeadm init`.** Prepare the installation:

1. Write `/course/examtasks/25/cluster.yaml` with a kubeadm `ClusterConfiguration` (`kubeadm.k8s.io/v1beta4`) that has:
   - cluster name `edge`
   - Kubernetes version `v1.35.0`
   - Pod subnet `10.42.0.0/16`, Service subnet `10.43.0.0/16`
   - control plane endpoint `edge-api.internal:6443`
2. Make sure `kubeadm config validate` accepts it
3. Write the list of images this installation needs into `/course/examtasks/25/images`

<details>
<summary>Hint</summary>

`kubeadm config print init-defaults` shows the field names. `kubeadm config images list --config <file>`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/examtasks/25/cluster.yaml <<'EOF'
apiVersion: kubeadm.k8s.io/v1beta4
kind: ClusterConfiguration
clusterName: edge
kubernetesVersion: v1.35.0
controlPlaneEndpoint: edge-api.internal:6443
networking:
  podSubnet: 10.42.0.0/16
  serviceSubnet: 10.43.0.0/16
EOF
kubeadm config validate --config /course/examtasks/25/cluster.yaml
kubeadm config images list --config /course/examtasks/25/cluster.yaml > /course/examtasks/25/images
```

</details>
