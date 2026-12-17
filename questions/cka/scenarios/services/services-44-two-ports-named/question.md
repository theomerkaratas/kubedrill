# HTTP and metrics

Create Service `svc2` in `services-44` selecting `app=duo`, with port `80` named `http` and port `9113` named `metrics`.

<details>
<summary>Hint</summary>

YAML, or `kubectl create service clusterip` with two `--tcp` flags and a patch for the names.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Service
metadata: {name: svc2, namespace: services-44}
spec:
  selector: {app: duo}
  ports: [{name: http, port: 80}, {name: metrics, port: 9113}]
YAML
```

</details>
