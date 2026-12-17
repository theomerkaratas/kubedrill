# Least-privilege Role

Create a ServiceAccount `builder` in Namespace `project-badger`. Create a Role and a RoleBinding, both also named `builder`, which allow the new ServiceAccount to **only create** pods and services in that Namespace.

<details>
<summary>Hint</summary>

`kubectl create role --help`, and test with `kubectl auth can-i ... --as`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-badger create serviceaccount builder
kubectl -n project-badger create role builder --verb=create --resource=pods,services
kubectl -n project-badger create rolebinding builder --role=builder --serviceaccount=project-badger:builder
```

</details>
