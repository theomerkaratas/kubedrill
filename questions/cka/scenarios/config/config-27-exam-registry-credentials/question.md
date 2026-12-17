# Registry credentials

Create a registry Secret `regcred` in Namespace `cx-build` for server `registry.internal:5000`, user `ci`, password `lab-only`. Then configure the ServiceAccount `default` of that Namespace so that new Pods use it automatically.

<details>
<summary>Hint</summary>

`kubectl create secret docker-registry`, then `imagePullSecrets` on the ServiceAccount.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cx-build create secret docker-registry regcred --docker-server=registry.internal:5000 --docker-username=ci --docker-password=lab-only
kubectl -n cx-build patch sa default -p '{"imagePullSecrets":[{"name":"regcred"}]}'
```

</details>
