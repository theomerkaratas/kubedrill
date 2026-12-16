# The catalog is down

Deployment `catalog` in Namespace `ts-store` was released a few minutes ago and has never been ready.

Find the problem and fix it. The app is supposed to run nginx `1.25` on Alpine.

<details>
<summary>Hint 1</summary>

`kubectl -n ts-store get pods`, then `describe` the Pod and read the Events at the bottom.

</details>

<details>
<summary>Hint 2</summary>

Look very carefully at the image tag.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-store get pods
kubectl -n ts-store describe pods | grep -A8 Events

kubectl -n ts-store set image deployment/catalog app=nginx:1.25-alpine
kubectl -n ts-store rollout status deployment/catalog --timeout=150s
```

`ErrImagePull` and `ImagePullBackOff` are the same problem: the second one only means the kubelet is waiting before it tries again.

</details>
