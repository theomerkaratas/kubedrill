# Running kubeadm one step at a time

Build a tiny PKI of your own with two phases. You will write into a scratch folder, so **the real cluster is not touched**.

1. Run the phase that creates **only the cluster CA**, with `--cert-dir /course/ka19/pki`
2. List the folder. What do you have?
3. Run the phase that creates **only the `apiserver-kubelet-client` certificate**, into the same folder
4. Verify that your new CA signed it: `openssl verify -CAfile <ca.crt> <cert>`

<details>
<summary>Hint 1</summary>

`kubeadm init phase certs --help` lists what can be created on its own.

</details>

<details>
<summary>Hint 2</summary>

`kubeadm init phase certs ca --cert-dir /course/ka19/pki`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm init phase certs ca --cert-dir /course/ka19/pki
ls /course/ka19/pki

kubeadm init phase certs apiserver-kubelet-client --cert-dir /course/ka19/pki
openssl verify -CAfile /course/ka19/pki/ca.crt /course/ka19/pki/apiserver-kubelet-client.crt
```

The second phase didn't create a new CA. It found `ca.crt` and `ca.key` in the folder and used them to sign. That is also what happens when you regenerate a single lost certificate on a real cluster.

</details>
