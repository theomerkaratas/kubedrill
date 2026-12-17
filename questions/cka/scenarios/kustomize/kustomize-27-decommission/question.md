# Switch off the old system

Namespace `k-crm` contains two applications. The old one is being retired. Everything that belongs to it was deployed from `/course/k27/legacy`.

1. Delete **all** resources which were created from `/course/k27/legacy`, and nothing else
2. The Namespace and the other application must stay
3. Do not delete the files

<details>
<summary>Hint 1</summary>

If `kubectl` can create everything from a kustomization in one command, it can do the opposite as well.

</details>

<details>
<summary>Hint 2</summary>

`kubectl delete -k <dir>`. Preview with `kubectl kustomize <dir>` first.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k27
kubectl kustomize legacy           # check what is going to be deleted
kubectl delete -k legacy
kubectl -n k-crm get deploy,svc,configmap
```

`kubectl delete -k` renders the kustomization and deletes the resulting objects. It is the counterpart of `kubectl apply -k`, and it also finds ConfigMaps with a generated hash suffix, as long as the files have not changed since they were applied.

</details>
