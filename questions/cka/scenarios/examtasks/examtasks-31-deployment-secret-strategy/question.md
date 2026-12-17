# Deployment with a Secret and a safe rollout

Deployment `portal` runs in Namespace `team-hydra`.

1. Create Secret `portal-db` with the key `password` set to `s3cure-lab`
2. Make the value available to the container as environment variable `DB_PASSWORD`, from the Secret
3. Configure rolling updates so that there is never fewer than the desired number of Pods, and at most one extra
4. Update the image to `nginx:1.28-alpine` and make sure the rollout completes

<details>
<summary>Hint</summary>

`kubectl create secret generic`, then `kubectl edit` the Deployment and use `env[].valueFrom.secretKeyRef`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-hydra create secret generic portal-db --from-literal=password=s3cure-lab
kubectl -n team-hydra patch deployment portal -p '{"spec":{"strategy":{"type":"RollingUpdate","rollingUpdate":{"maxSurge":1,"maxUnavailable":0}},"template":{"spec":{"containers":[{"name":"portal","image":"nginx:1.28-alpine","env":[{"name":"DB_PASSWORD","valueFrom":{"secretKeyRef":{"name":"portal-db","key":"password"}}}]}]}}}}'
kubectl -n team-hydra rollout status deployment portal --timeout=240s
```

</details>
