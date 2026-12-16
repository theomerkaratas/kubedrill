# How components log in

Find out who two components are.

1. Extract the client certificate from `/etc/kubernetes/scheduler.conf` and read its subject. Write the **user name** (the CN) into `/course/ka14/scheduler.txt`
2. Do the same for `/etc/kubernetes/controller-manager.conf`, into `/course/ka14/controller-manager.txt`

Shortcut: every kubeconfig can also just tell you: `kubectl --kubeconfig FILE auth whoami`.

<details>
<summary>Hint 1</summary>

`kubectl --kubeconfig /etc/kubernetes/scheduler.conf auth whoami`

</details>

<details>
<summary>Hint 2</summary>

By hand: `grep client-certificate-data FILE | awk '{print $2}' | base64 -d | openssl x509 -noout -subject`

</details>

<details>
<summary>Show solution</summary>

```bash
grep client-certificate-data /etc/kubernetes/scheduler.conf | awk '{print $2}' | base64 -d | openssl x509 -noout -subject
kubectl --kubeconfig /etc/kubernetes/controller-manager.conf auth whoami

echo system:kube-scheduler > /course/ka14/scheduler.txt
echo system:kube-controller-manager > /course/ka14/controller-manager.txt
```

The scheduler is the user `system:kube-scheduler`, and there are built-in ClusterRoles bound to exactly that name. This is why copying `admin.conf` somewhere is dangerous: whoever holds the file *is* the admin.

</details>
