# Switch to the Recreate strategy

Deployment `report` in Namespace `ckad-recreate-strategy` runs 3 replicas of `nginx:1.26-alpine` (container `report`) with the default strategy.

Change it to the `Recreate` strategy, update the image to `nginx:1.27-alpine` and set the annotation `kubernetes.io/change-cause` of the Deployment to `upgrade to 1.27`. Wait for the rollout.

<details>
<summary>Hint 1</summary>

The `rollingUpdate` settings are not allowed together with `Recreate`. Set them to `null` in the patch.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-recreate-strategy patch deployment report -p '{"spec":{"strategy":{"type":"Recreate","rollingUpdate":null}}}'
kubectl -n ckad-recreate-strategy set image deployment/report report=nginx:1.27-alpine
kubectl -n ckad-recreate-strategy annotate deployment/report kubernetes.io/change-cause="upgrade to 1.27" --overwrite
kubectl -n ckad-recreate-strategy rollout status deployment/report
```

</details>
