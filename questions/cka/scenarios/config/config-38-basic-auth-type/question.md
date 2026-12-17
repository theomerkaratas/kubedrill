# A typed Secret

Create Secret `ftp-login` in `config-38` of type `kubernetes.io/basic-auth` with username `loader` and password `p4ss-88`.

<details>
<summary>Hint</summary>

`kubectl create secret generic --type=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-38 create secret generic ftp-login --type=kubernetes.io/basic-auth --from-literal=username=loader --from-literal=password=p4ss-88
```

</details>
