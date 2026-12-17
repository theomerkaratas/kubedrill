# Join command with a short-lived token

A new worker will be added this afternoon. Create a bootstrap token which is valid for `2h` and has the description `worker-rack-7`, and write the complete join command for it to `/course/kubeadm-36/join.sh`.

<details>
<summary>Hint</summary>

`kubeadm token create` can print the join command.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token create --ttl 2h --description worker-rack-7 --print-join-command > /course/kubeadm-36/join.sh
```

</details>
