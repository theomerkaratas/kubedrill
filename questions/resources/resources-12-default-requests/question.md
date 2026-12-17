# Defaults for a Namespace

Create LimitRange `defaults` in Namespace `resources-12`: a container that specifies nothing gets a memory request of `48Mi` and a memory limit of `192Mi`.

<details>
<summary>Hint</summary>

`spec.limits[0]` with `type: Container`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: LimitRange
metadata: {name: defaults, namespace: resources-12}
spec:
  limits:
    - type: Container
      defaultRequest: {memory: 48Mi}
      default: {memory: 192Mi}
YAML
```

</details>
