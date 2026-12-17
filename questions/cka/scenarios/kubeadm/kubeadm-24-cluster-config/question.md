# Read the cluster configuration

Find the **service subnet** of this cluster and write it (the CIDR only) into `/course/ax24/subnet.txt`.

<details>
<summary>Hint 1</summary>

Look for `serviceSubnet`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap kubeadm-config -o yaml | awk '/serviceSubnet/{print $2}' > /course/ax24/subnet.txt
```

`podSubnet` is right next to it, and is the other one you get asked for.

</details>
