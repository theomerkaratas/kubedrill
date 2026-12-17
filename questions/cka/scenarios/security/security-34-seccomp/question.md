# The runtime's seccomp profile

Create Pod `filtered` in `security-34` (image `nginx:1.27-alpine`) which uses the container runtime's default seccomp profile.

<details>
<summary>Hint</summary>

`securityContext.seccompProfile.type`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: filtered, namespace: security-34}
spec:
  terminationGracePeriodSeconds: 1
  securityContext: {seccompProfile: {type: RuntimeDefault}}
  containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
```

</details>
