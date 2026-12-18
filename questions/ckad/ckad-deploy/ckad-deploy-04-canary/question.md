# Send a share of traffic to a canary

In Namespace `ckad-canary` Deployment `shop-stable` runs 4 replicas (`nginx:1.26-alpine`) behind Service `shop` (selector `app: shop`).

Add a Deployment `shop-canary` with image `nginx:1.27-alpine` and **1** replica, so that about one in five requests reaches the new version. Do not change the Service or `shop-stable`. Give the canary Pods the label `track: canary`.

<details>
<summary>Hint 1</summary>

The canary Pods need the label the Service selects, and their Deployment needs a selector of its own that does not match the stable Pods.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: shop-canary
  namespace: ckad-canary
spec:
  replicas: 1
  selector:
    matchLabels:
      app: shop
      track: canary
  template:
    metadata:
      labels:
        app: shop
        track: canary
    spec:
      containers:
        - name: shop
          image: nginx:1.27-alpine
YAML
```

</details>
