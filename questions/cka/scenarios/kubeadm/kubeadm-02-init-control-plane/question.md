# Create a new cluster

You have been given an empty machine, `kube-new`, which should become the control plane of a **new, separate cluster**. You can reach it with `ssh kube-new`.

On `kube-new`:

1. Initialize a control plane with kubeadm, using Kubernetes version `v1.35.0` and the Pod network CIDR `10.200.0.0/16`
2. Set up `kubectl` for the user `root`, so that `kubectl get nodes` works without any flags or environment variables

> You don't have to install a CNI plugin. The node may stay `NotReady`.

<details>
<summary>Hint 1</summary>

It is one kubeadm command with two flags, plus copying a kubeconfig. Read the end of the output of that command.

</details>

<details>
<summary>Hint 2</summary>

`kubeadm init --kubernetes-version ... --pod-network-cidr ...`, then copy `/etc/kubernetes/admin.conf` to `$HOME/.kube/config`.

</details>

<details>
<summary>Show solution</summary>

```bash
ssh kube-new
kubeadm init --kubernetes-version v1.35.0 --pod-network-cidr 10.200.0.0/16

mkdir -p $HOME/.kube
cp /etc/kubernetes/admin.conf $HOME/.kube/config

kubectl get nodes
exit
```

`kubeadm init` prints the commands for the kubeconfig at the end of its output, so you don't have to memorize them. If an attempt goes wrong, run `kubeadm reset -f` and try again.

</details>
