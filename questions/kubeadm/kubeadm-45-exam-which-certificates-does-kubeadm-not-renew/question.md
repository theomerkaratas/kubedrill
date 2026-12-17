# Which certificates does kubeadm not renew

Write the path of the **client certificate the kubelet on the control plane currently uses** to talk to the API server into `/course/kubeadm-45/path`, and its issuer line (as printed by `openssl x509 -noout -issuer`) into `/course/kubeadm-45/issuer`.

<details>
<summary>Hint</summary>

Look into `/var/lib/kubelet/pki`.

</details>

<details>
<summary>Show solution</summary>

```bash
p=/var/lib/kubelet/pki/kubelet-client-current.pem
echo $p > /course/kubeadm-45/path
openssl x509 -noout -issuer -in $p > /course/kubeadm-45/issuer
```

</details>
