# A kubeconfig for a robot

ServiceAccount `deployer` in Namespace `hardtasks-34` may list Pods there. Write a kubeconfig to `/course/hardtasks/34/deployer.conf` with which `kubectl --kubeconfig /course/hardtasks/34/deployer.conf get pods -n hardtasks-34` works as that ServiceAccount.

<details>
<summary>Hint</summary>

`kubectl create token`, then `kubectl config set-cluster / set-credentials / set-context` with `--kubeconfig`.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/hardtasks/34/deployer.conf
k="kubectl config --kubeconfig $f"
$k set-cluster lab --server=https://cka-control-plane:6443 --certificate-authority=/etc/kubernetes/pki/ca.crt --embed-certs
$k set-credentials deployer --token=$(kubectl -n hardtasks-34 create token deployer)
$k set-context deployer --cluster=lab --user=deployer
$k use-context deployer
```

</details>
