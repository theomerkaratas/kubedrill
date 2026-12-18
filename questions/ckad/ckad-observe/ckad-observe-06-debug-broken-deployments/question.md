# Debug two broken Deployments

In Namespace `ckad-debug-broken-deployments` two Deployments are broken: `frontend` and `worker`. Find out why and fix **both Deployments**. Keep their names, replicas and the main purpose of the container. In the end all Pods have to run.

<details>
<summary>Hint 1</summary>

`frontend` has `ImagePullBackOff`. For `worker` run `kubectl logs` on one of its Pods.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-debug-broken-deployments set image deployment/frontend frontend=nginx:1.27-alpine
kubectl -n ckad-debug-broken-deployments patch deployment worker --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/command","value":["sh","-c","echo working; sleep 3600"]}]'
kubectl -n ckad-debug-broken-deployments rollout status deployment/frontend
kubectl -n ckad-debug-broken-deployments rollout status deployment/worker
```

`kubectl -n ckad-debug-broken-deployments describe pod -l app=frontend` and `kubectl -n ckad-debug-broken-deployments logs deploy/worker` show the causes. `frontend` used the tag `nginx:1.27-alpne`. `worker` ran the command `ech`, which does not exist.

</details>
