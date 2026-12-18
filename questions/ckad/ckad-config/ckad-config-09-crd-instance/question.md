# Use a custom resource

The cluster has a CRD for the kind `CronTab`.

1. Write the **name of the CRD** (the `NAME` of `kubectl get crd`) into `/course/ckad/crd-instance/crd.txt`.
2. Create a CronTab `nightly` in Namespace `ckad-crd-instance` with `spec.cronSpec: "0 3 * * *"`, `spec.image: backup:1.4` and `spec.replicas: 2`.

<details>
<summary>Hint 1</summary>

`kubectl get crd` and `kubectl explain crontab.spec`. The `apiVersion` is `<group>/<version>`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get crd -o name | grep -i crontab | cut -d/ -f2 > /course/ckad/crd-instance/crd.txt
kubectl apply -f - <<'YAML'
apiVersion: stable.example.com/v1
kind: CronTab
metadata:
  name: nightly
  namespace: ckad-crd-instance
spec:
  cronSpec: "0 3 * * *"
  image: backup:1.4
  replicas: 2
YAML
```

</details>
