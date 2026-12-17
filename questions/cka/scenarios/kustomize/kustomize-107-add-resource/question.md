# A file that is not deployed

`/course/kustomize/107/app` contains a Deployment **and** a Service, but `kubectl apply -k` only ever creates the Deployment. Fix that and apply.

<details>
<summary>Hint</summary>

Compare `ls` with `resources:`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's|  - deploy.yaml|  - deploy.yaml\n  - svc.yaml|' /course/kustomize/107/app/kustomization.yaml
kubectl apply -k /course/kustomize/107/app
```

</details>
