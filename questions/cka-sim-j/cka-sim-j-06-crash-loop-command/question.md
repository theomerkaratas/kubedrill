# A Deployment that keeps restarting

The Pod of Deployment `moss-worker` in Namespace `j-moss` crashes and restarts continuously. Find out why and fix it, so that the Pod is running and stable, without restarts.

<details>
<summary>Hint</summary>

`kubectl logs --previous`, then read the command of the container slowly.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n j-moss patch deployment moss-worker --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/command","value":["sh","-c","while true; do echo working; sleep 5; done"]}]'
kubectl -n j-moss rollout status deployment moss-worker --timeout=180s
```

</details>
