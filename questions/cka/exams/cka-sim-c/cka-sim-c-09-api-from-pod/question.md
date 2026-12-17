# Call the API from a Pod

ServiceAccount `pod-viewer` exists in Namespace `project-stork`.

1. Create a Pod `pod-probe` with image `nginx:1-alpine` in that Namespace, using this ServiceAccount
2. Exec into the Pod and use `curl` to query all Pods in Namespace `project-stork` from the Kubernetes API
3. Write the response into `/course/sim-c/9/result.json` on the control plane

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
metadata: {name: pod-probe, namespace: project-stork}
spec:
  serviceAccountName: pod-viewer
  containers:
    - {name: main, image: "nginx:1-alpine"}
EOF
kubectl -n project-stork wait --for=condition=Ready pod/pod-probe --timeout=180s
kubectl -n project-stork exec pod-probe -- sh -c 'd=/var/run/secrets/kubernetes.io/serviceaccount; curl -s --cacert $d/ca.crt -H "Authorization: Bearer $(cat $d/token)" https://kubernetes.default/api/v1/namespaces/project-stork/pods' > /course/sim-c/9/result.json
```

</details>
