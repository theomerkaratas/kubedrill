# Nothing above 512Mi

Make Namespace `admission-34` reject any container with a memory limit above `512Mi`, with LimitRange `ceiling`.

<details>
<summary>Hint</summary>

`spec.limits[].max`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: LimitRange
metadata: {name: ceiling, namespace: admission-34}
spec:
  limits:
    - type: Container
      max: {memory: 512Mi}
YAML
```

</details>
