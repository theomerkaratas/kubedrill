# The object that will not die

Backup `stuck` in Namespace `cr09` was deleted, but it is still there. Its operator was uninstalled months ago.

1. Find out why it is not going away
2. Get rid of it

<details>
<summary>Hint 1</summary>

`kubectl -n cr09 get backups.cr09.example.com stuck -o yaml`, look at `metadata`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl patch ... --type=merge -p '{"metadata":{"finalizers":null}}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cr09 get backups.cr09.example.com stuck -o yaml
kubectl -n cr09 patch backups.cr09.example.com stuck --type=merge -p '{"metadata":{"finalizers":null}}'
sleep 2
```

Removing a finalizer by hand means the cleanup it stood for will never run, so be sure nobody is going to do it.

</details>
