# Write an init configuration

Write a kubeadm `ClusterConfiguration` (`kubeadm.k8s.io/v1beta4`) to `/course/kubeadm/50/init.yaml` with Pod subnet `10.99.0.0/16` and Service subnet `10.111.0.0/16`. It must pass `kubeadm config validate`.

<details>
<summary>Hint</summary>

`kubeadm config print init-defaults` gives you a starting point.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kubeadm/50/init.yaml <<YAML
apiVersion: kubeadm.k8s.io/v1beta4
kind: ClusterConfiguration
networking:
  podSubnet: 10.99.0.0/16
  serviceSubnet: 10.111.0.0/16
YAML
kubeadm config validate --config /course/kubeadm/50/init.yaml
```

</details>
