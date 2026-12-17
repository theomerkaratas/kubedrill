# What is a bootstrap token, really?

1. Create a bootstrap token which is valid for `1h` and has the description `learning`
2. Find it with `kubeadm token list`
3. Now find the **same token with kubectl**. Write the name of the Secret it is stored in into `/course/ka18/secret.txt`

<details>
<summary>Hint 1</summary>

`kubeadm token create --help`: look for `--ttl` and `--description`.

</details>

<details>
<summary>Hint 2</summary>

The Secret is called `bootstrap-token-` followed by the part of the token before the dot.

</details>

<details>
<summary>Show solution</summary>

```bash
token=$(kubeadm token create --ttl 1h --description learning)
kubeadm token list
kubectl -n kube-system get secrets | grep bootstrap-token

echo "bootstrap-token-${token%%.*}" > /course/ka18/secret.txt
```

The first six characters are the ID and become part of the Secret's name. If a token leaks, deleting that Secret revokes it immediately.

</details>
