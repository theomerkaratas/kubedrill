# A leaked token

Somebody pasted a bootstrap token of this cluster into a public chat. With it, anyone who can reach the API server could add their own machine as a node.

On the control plane:

1. List the bootstrap tokens and **delete the leaked one**. Its description gives it away
2. Create a new token which is valid for `2` hours and has the description `ci-runner`
3. Save the complete join command for the new token to `/course/kubeadm-06/join.sh`

<details>
<summary>Hint 1</summary>

All of it is under `kubeadm token`. It has subcommands for listing, deleting and creating.

</details>

<details>
<summary>Hint 2</summary>

`kubeadm token list`, `kubeadm token delete <id>`, `kubeadm token create --ttl ... --description ... --print-join-command`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token list
kubeadm token delete leak01

kubeadm token create --ttl 2h --description ci-runner --print-join-command > /course/kubeadm-06/join.sh

cat /course/kubeadm-06/join.sh
kubeadm token list
```

Tokens are valid for 24 hours unless you pass `--ttl`. `--ttl 0` means they never expire, which is what made this leak so bad. They are stored as Secrets named `bootstrap-token-<id>` in Namespace `kube-system`.

</details>
