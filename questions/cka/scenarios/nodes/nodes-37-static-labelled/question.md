# A static Pod with a label

Create static Pod `nodes-37-cache` on the control plane, Namespace `default`, image `redis:7-alpine`, with the label `tier=edge-35`.

<details>
<summary>Hint</summary>

`/etc/kubernetes/manifests/`

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/kubernetes/manifests/nodes-37-cache.yaml <<YAML
apiVersion: v1
kind: Pod
metadata:
  name: nodes-37-cache
  namespace: default
  labels: {tier: edge-35}
spec:
  containers: [{name: redis, image: "redis:7-alpine"}]
YAML
```

</details>
