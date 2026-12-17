# ServiceAccount, RBAC and a Deployment

In Namespace `team-atlas`:

1. Create ServiceAccount `inventory`
2. Create Role `inventory-reader` which allows `get`, `list` and `watch` on **pods** and **deployments**, and nothing else
3. Bind it to the ServiceAccount with RoleBinding `inventory-reader`
4. Create Deployment `inventory-api` with image `nginx:1.27-alpine` and 2 replicas, running as that ServiceAccount

<details>
<summary>Hint</summary>

Deployments are in the `apps` API group; `kubectl create role` works that out for you. `kubectl set serviceaccount` changes an existing Deployment.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-atlas create serviceaccount inventory
kubectl -n team-atlas create role inventory-reader --verb=get,list,watch --resource=pods,deployments.apps
kubectl -n team-atlas create rolebinding inventory-reader --role=inventory-reader --serviceaccount=team-atlas:inventory
kubectl -n team-atlas create deployment inventory-api --image=nginx:1.27-alpine --replicas=2 --dry-run=client -o yaml \
  | sed 's|    spec:|    spec:\n      serviceAccountName: inventory|' | kubectl apply -f -
kubectl -n team-atlas rollout status deployment inventory-api --timeout=120s
```

</details>
