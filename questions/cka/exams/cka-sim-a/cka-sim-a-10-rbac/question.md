# Least-privilege Role

Create a ServiceAccount `importer` in Namespace `project-otter`. Create a Role and a RoleBinding, both also named `importer`, which allow the new ServiceAccount to **only create** configmaps and secrets in that Namespace.

<details>
<summary>Hint</summary>

`kubectl create role --help`, and test with `kubectl auth can-i ... --as`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-otter create serviceaccount importer
kubectl -n project-otter create role importer --verb=create --resource=configmaps,secrets
kubectl -n project-otter create rolebinding importer --role=importer --serviceaccount=project-otter:importer
```

</details>
