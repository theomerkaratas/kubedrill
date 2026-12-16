# Add a worker node

The cluster needs more capacity. A prepared machine called `node01` is waiting: containerd, kubeadm and kubelet are installed, but it is not part of any cluster. You can reach it with `ssh node01`.

1. Join `node01` to the cluster as a **worker node**
2. The node must show up as `Ready` in `kubectl get nodes`

<details>
<summary>Hint 1</summary>

You need a command from the control plane, which you then run on the worker. kubeadm can print that command for you.

</details>

<details>
<summary>Hint 2</summary>

Look at the flags of `kubeadm token create --help`. One of them prints the complete join command.

</details>

<details>
<summary>Show solution</summary>

On the control plane, create a token and let kubeadm print the complete join command:

```bash
kubeadm token create --print-join-command
```

Copy the printed command, then run it on the new machine: `ssh node01`, paste, `exit`. Both steps in one go:

```bash
join_command=$(kubeadm token create --print-join-command)
ssh node01 "$join_command"
```

Back on the control plane, check the result. It takes a few seconds until the node is `Ready`:

```bash
for i in $(seq 30); do kubectl get node node01 2>/dev/null | grep -q ' Ready ' && break; sleep 3; done
kubectl get nodes
```

The one thing to remember is `kubeadm token create --print-join-command`. It is run on the control plane, and its output is run on the worker.

</details>
