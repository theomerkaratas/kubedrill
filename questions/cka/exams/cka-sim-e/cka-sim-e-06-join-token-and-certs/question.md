# Prepare a node join and audit certificates

1. A worker will be added this afternoon. Create a join command for it, with a token that is valid for **2 hours** and has the description `afternoon-worker`. Save the complete command into `/course/sim-e/6/join.sh`
2. Write the output of kubeadm's certificate expiration check into `/course/sim-e/6/certs`

<details>
<summary>Hint</summary>

`kubeadm token create --help` and `kubeadm certs --help`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token create --ttl 2h --description afternoon-worker --print-join-command > /course/sim-e/6/join.sh
kubeadm certs check-expiration > /course/sim-e/6/certs
```

</details>
