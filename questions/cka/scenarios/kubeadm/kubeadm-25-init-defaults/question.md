# Generate a starting config for kubeadm init

Save the default configuration for `kubeadm init` to `/course/ax25/init.yaml`. Do not run `kubeadm init`.

<details>
<summary>Hint 1</summary>

`kubeadm config print --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm config print init-defaults > /course/ax25/init.yaml
```

The file contains two documents: `InitConfiguration` for this node and `ClusterConfiguration` for the cluster.

</details>
