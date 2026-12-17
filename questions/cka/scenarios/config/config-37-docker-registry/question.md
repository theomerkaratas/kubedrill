# Credentials for a registry

In `config-37` create image pull Secret `regcred` for server `registry.kubedrill.local`, user `bot`, password `hunter-42`, and add it to the `default` ServiceAccount.

<details>
<summary>Hint</summary>

`kubectl create secret docker-registry`, and `imagePullSecrets` of the ServiceAccount.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-37 create secret docker-registry regcred --docker-server=registry.kubedrill.local --docker-username=bot --docker-password=hunter-42
kubectl -n config-37 patch sa default -p '{"imagePullSecrets":[{"name":"regcred"}]}'
```

</details>
