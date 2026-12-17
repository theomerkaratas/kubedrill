# Talk to the API with the Pod's own token

ServiceAccount `inventory` in Namespace `hard-api` should be able to list ConfigMaps in that Namespace, but it has no permissions at all.

1. Grant exactly that
2. Run a Pod `probe` with image `nginx:1-alpine` which uses the ServiceAccount
3. From **inside** the Pod, list the ConfigMaps of the Namespace with `curl` against the API, verifying the server certificate. Save the JSON response to `/course/hard/25/configmaps.json` on the control plane

<details>
<summary>Hint</summary>

Token and CA are in `/var/run/secrets/kubernetes.io/serviceaccount/`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-api create role cm-lister --verb=list --resource=configmaps
kubectl -n hard-api create rolebinding inventory --role=cm-lister --serviceaccount=hard-api:inventory
kubectl -n hard-api run probe --image=nginx:1-alpine --overrides='{"spec":{"serviceAccountName":"inventory"}}'
kubectl -n hard-api wait --for=condition=Ready pod/probe --timeout=180s
kubectl -n hard-api exec probe -- sh -c 'd=/var/run/secrets/kubernetes.io/serviceaccount; curl -s --cacert $d/ca.crt -H "Authorization: Bearer $(cat $d/token)" https://kubernetes.default/api/v1/namespaces/hard-api/configmaps' > /course/hard/25/configmaps.json
```

</details>
