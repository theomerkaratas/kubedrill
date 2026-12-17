# Call the API from a Pod

ServiceAccount `config-viewer` exists in Namespace `project-heron`.

1. Create a Pod `config-probe` with image `nginx:1-alpine` in that Namespace, using this ServiceAccount
2. Exec into the Pod and use `curl` to query all ConfigMaps in Namespace `project-heron` from the Kubernetes API
3. Write the response into `/course/sim-b/9/result.json` on the control plane

<details>
<summary>Hint</summary>

The token and the CA are in `/var/run/secrets/kubernetes.io/serviceaccount/`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: config-probe, namespace: project-heron}
spec:
  serviceAccountName: config-viewer
  containers:
    - {name: main, image: "nginx:1-alpine"}
EOF
kubectl -n project-heron wait --for=condition=Ready pod/config-probe --timeout=180s
kubectl -n project-heron exec config-probe -- sh -c 'd=/var/run/secrets/kubernetes.io/serviceaccount; curl -s --cacert $d/ca.crt -H "Authorization: Bearer $(cat $d/token)" https://kubernetes.default/api/v1/namespaces/project-heron/configmaps' > /course/sim-b/9/result.json
```

</details>
