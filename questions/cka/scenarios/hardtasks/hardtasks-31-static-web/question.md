# A static Pod with a probe

Create a **static Pod** on `cka-control-plane` named `hardtasks-31-static` in Namespace `default`: image `nginx:1.27-alpine`, with an HTTP readiness probe on `/`, port `80`.

<details>
<summary>Hint</summary>

`/etc/kubernetes/manifests/`. The Pod shows up with the node name appended.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /etc/kubernetes/manifests/hardtasks-31-static.yaml <<YAML
apiVersion: v1
kind: Pod
metadata: {name: hardtasks-31-static, namespace: default}
spec:
  containers:
    - name: web
      image: nginx:1.27-alpine
      readinessProbe: {httpGet: {path: /, port: 80}}
YAML
for i in $(seq 60); do kubectl get pod hardtasks-31-static-cka-control-plane >/dev/null 2>&1 && break; sleep 2; done
```

</details>
