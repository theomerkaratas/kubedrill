# no matches for Id Deployment

`/course/kz66/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz66`. Nothing is applied yet. It also has a patch, and `kubectl apply -k /course/kz66/app` fails. Fix it and apply. The app must end up with 3 replicas.

<details>
<summary>Hint 1</summary>

Run `kubectl kustomize` on the directory and read which name it cannot find.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/name: web-app/name: web/' /course/kz66/app/scale.yaml
kubectl apply -k /course/kz66/app
```

The patch said `web-app`, the Deployment is called `web`.

</details>
