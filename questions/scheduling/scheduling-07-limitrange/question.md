# Default limits for a whole Namespace

In Namespace `sc07`:

1. Create a LimitRange `defaults` so that containers get a default request of `50m` CPU and a default limit of `200m` CPU
2. **After that**, create a Pod `probe`, image `busybox:1.36`, command `sleep 1d`, without any resource settings
3. Look at the Pod. Where did its resources come from?

<details>
<summary>Hint 1</summary>

`default` is the limit, `defaultRequest` is the request.

</details>

<details>
<summary>Hint 2</summary>

Docs: "Configure Default CPU Requests and Limits for a Namespace".

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: v1
kind: LimitRange
metadata: {name: defaults, namespace: sc07}
spec:
  limits:
    - type: Container
      default: {cpu: 200m}
      defaultRequest: {cpu: 50m}
EOF
sleep 2
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: probe, namespace: sc07}
spec:
  terminationGracePeriodSeconds: 0

  containers:
    - {name: app, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n sc07 wait --for=condition=Ready pod/probe --timeout=180s
```

You never wrote `resources`, and the Pod has them. The LimitRange injected them at creation time.

</details>
