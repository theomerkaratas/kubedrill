# Get the CA out of a kubeconfig

Extract the CA certificate embedded in `/etc/kubernetes/admin.conf` and save it decoded (PEM) as `/course/kubeconfig/40/ca.pem`.

<details>
<summary>Hint</summary>

`kubectl config view --raw -o jsonpath=...` and `base64 -d`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig /etc/kubernetes/admin.conf view --raw -o jsonpath='{.clusters[0].cluster.certificate-authority-data}' | base64 -d > /course/kubeconfig/40/ca.pem
```

</details>
