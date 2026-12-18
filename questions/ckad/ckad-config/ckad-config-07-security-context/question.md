# Harden a container

Create a Pod `hardened` in Namespace `ckad-security-context` (`busybox:1.36`, command `sleep 3600`). It has to:

- run as user and group `10001`, and refuse to start as root (`runAsNonRoot`)
- have a read-only root file system
- not allow privilege escalation
- drop **all** Linux capabilities
- use the `RuntimeDefault` seccomp profile

<details>
<summary>Hint 1</summary>

`kubectl explain pod.spec.containers.securityContext`. `seccompProfile` can be set for the whole Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: hardened
  namespace: ckad-security-context
spec:
  securityContext:
    runAsUser: 10001
    runAsGroup: 10001
    runAsNonRoot: true
    seccompProfile:
      type: RuntimeDefault
  containers:
    - name: app
      image: busybox:1.36
      command: ["sleep", "3600"]
      securityContext:
        readOnlyRootFilesystem: true
        allowPrivilegeEscalation: false
        capabilities:
          drop: ["ALL"]
YAML
```

</details>
