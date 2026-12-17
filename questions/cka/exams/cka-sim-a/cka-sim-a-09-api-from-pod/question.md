# Call the API from a Pod

ServiceAccount `vault-viewer` exists in Namespace `project-falcon`.

1. Create a Pod `api-probe` with image `nginx:1-alpine` in that Namespace, using this ServiceAccount
2. Exec into the Pod and use `curl` to query all Secrets in Namespace `project-falcon` from the Kubernetes API
3. Write the response into `/course/sim-a/9/result.json` on the control plane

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
metadata: {name: api-probe, namespace: project-falcon}
spec:
  serviceAccountName: vault-viewer
  containers:
    - {name: main, image: "nginx:1-alpine"}
EOF
kubectl -n project-falcon wait --for=condition=Ready pod/api-probe --timeout=180s
kubectl -n project-falcon exec api-probe -- sh -c 'd=/var/run/secrets/kubernetes.io/serviceaccount; curl -s --cacert $d/ca.crt -H "Authorization: Bearer $(cat $d/token)" https://kubernetes.default/api/v1/namespaces/project-falcon/secrets' > /course/sim-a/9/result.json
```

</details>
