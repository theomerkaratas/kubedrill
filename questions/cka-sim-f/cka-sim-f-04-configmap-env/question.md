# Environment variables from a ConfigMap

In Namespace `f-shop`:

1. Create ConfigMap `shop-settings` with `APP_MODE=production` and `LOG_VERBOSITY=info`
2. Change the existing Deployment `shop-web` so that its container gets the environment variables `APP_MODE` and `LOG_VERBOSITY` **from that ConfigMap**

<details>
<summary>Hint</summary>

`kubectl create configmap --from-literal`, then `kubectl set env deployment/... --from=configmap/...`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n f-shop create configmap shop-settings --from-literal=APP_MODE=production --from-literal=LOG_VERBOSITY=info
kubectl -n f-shop set env deployment shop-web --from=configmap/shop-settings
```

</details>
