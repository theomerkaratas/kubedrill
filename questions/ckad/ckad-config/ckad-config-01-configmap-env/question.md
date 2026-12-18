# Configure a Pod with a ConfigMap

In Namespace `ckad-configmap-env`:

1. Create a ConfigMap `app-config` with the literals `LOG_LEVEL=debug` and `REGION=eu-west`.
2. Create a Pod `cfg-env` (`busybox:1.36`, command `sleep 3600`) that gets **all** keys of the ConfigMap as environment variables, and additionally the variable `LEVEL` with the value of the key `LOG_LEVEL`.

<details>
<summary>Hint 1</summary>

`kubectl create configmap --help`. For the Pod, generate YAML with `kubectl run --dry-run=client -o yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-configmap-env create configmap app-config --from-literal=LOG_LEVEL=debug --from-literal=REGION=eu-west
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: cfg-env
  namespace: ckad-configmap-env
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: ["sleep", "3600"]
      envFrom:
        - configMapRef:
            name: app-config
      env:
        - name: LEVEL
          valueFrom:
            configMapKeyRef:
              name: app-config
              key: LOG_LEVEL
YAML
```

</details>
