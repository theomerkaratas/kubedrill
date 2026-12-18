# Use a dedicated ServiceAccount

In Namespace `ckad-service-account` create a ServiceAccount `reporter` and a Pod `report-pod` (`busybox:1.36`, command `sleep 3600`) that runs as it. The Pod must **not** get an API token mounted.

<details>
<summary>Hint 1</summary>

The field can be set on the ServiceAccount or on the Pod. For this task, set it on the Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-service-account create serviceaccount reporter
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: report-pod
  namespace: ckad-service-account
spec:
  serviceAccountName: reporter
  automountServiceAccountToken: false
  containers:
    - name: report
      image: busybox:1.36
      command: ["sleep", "3600"]
YAML
```

</details>
