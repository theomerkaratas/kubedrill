# Default requests and limits for a Namespace

Developers keep creating Pods in Namespace `g-sandbox` without any resources set.

1. Create LimitRange `defaults` there, so that a container without resources gets a request of `100m` CPU and `128Mi` memory, and a limit of `500m` CPU and `256Mi` memory
2. Then create Pod `sample` with image `nginx:1.27-alpine` and **no** resources in your manifest, and confirm it received those values

<details>
<summary>Hint</summary>

In a LimitRange, `defaultRequest` sets the requests and `default` sets the limits. It only applies to Pods created afterwards.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: LimitRange
metadata: {name: defaults, namespace: g-sandbox}
spec:
  limits:
    - type: Container
      defaultRequest: {cpu: 100m, memory: 128Mi}
      default: {cpu: 500m, memory: 256Mi}
EOF
sleep 2
kubectl -n g-sandbox run sample --image=nginx:1.27-alpine
```

</details>
