# Least-privilege Role

Create a ServiceAccount `scheduler-bot` in Namespace `project-seal`. Create a Role and a RoleBinding, both also named `scheduler-bot`, which allow the new ServiceAccount to **only create** jobs and cronjobs in that Namespace.

<details>
<summary>Hint</summary>

`kubectl create role --help`, and test with `kubectl auth can-i ... --as`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-seal create serviceaccount scheduler-bot
kubectl -n project-seal create role scheduler-bot --verb=create --resource=jobs,cronjobs
kubectl -n project-seal create rolebinding scheduler-bot --role=scheduler-bot --serviceaccount=project-seal:scheduler-bot
```

</details>
