# Give a whole team access

Role `viewer` exists in Namespace `rb11`. Bind it to the group `developers` with a RoleBinding named `devs`.

<details>
<summary>Hint 1</summary>

`kubectl create rolebinding --help`, look for `--group`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rb11 create rolebinding devs --role=viewer --group=developers
```

Kubernetes has no user or group objects. The group name comes from the certificate or the identity provider.

</details>
