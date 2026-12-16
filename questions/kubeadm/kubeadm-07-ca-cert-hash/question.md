# The join command, without the shortcut

You know `kubeadm token create --print-join-command`. This time, build the join command yourself, so that you understand what is in it. **Do not use `--print-join-command`.**

On the control plane:

1. Calculate the discovery hash of the cluster's CA certificate, `/etc/kubernetes/pki/ca.crt`
2. Write it to `/course/kubeadm-07/hash.txt`, in the format `sha256:<hash>`
3. Create a token, and write the complete command a worker would use to join this cluster to `/course/kubeadm-07/join.sh`. The API server is reachable at `cka-control-plane:6443`

> You don't have to join a node.

<details>
<summary>Hint 1</summary>

The hash is the SHA-256 of the CA's **public key** in DER format, not of the certificate file. Search the Kubernetes docs for `discovery-token-ca-cert-hash`.

</details>

<details>
<summary>Hint 2</summary>

Chain three commands: `openssl x509 -pubkey -in ca.crt`, then `openssl pkey -pubin -outform der`, then `openssl dgst -sha256`. A plain `kubeadm token create` prints a token.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/kubeadm-07

hash=$(openssl x509 -pubkey -in /etc/kubernetes/pki/ca.crt \
  | openssl pkey -pubin -outform der \
  | openssl dgst -sha256 -r | cut -d' ' -f1)
echo "sha256:$hash" > hash.txt

token=$(kubeadm token create)
echo "kubeadm join cka-control-plane:6443 --token $token --discovery-token-ca-cert-hash sha256:$hash" > join.sh
cat join.sh
```

A join command has three parts: **where** the API server is, a **token** which proves to the cluster that the node may join, and a **CA hash** which proves to the node that it is talking to the right cluster. The `openssl` pipeline is in the Kubernetes docs for `kubeadm join`, which you can open during the exam.

</details>
