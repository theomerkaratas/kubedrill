# A Service for something outside the cluster

A webserver runs directly on the network of node `cka-control-plane`, on port `9999`. Service `legacy-web` in Namespace `j-legacy` has no selector and is supposed to make that webserver available to Pods on port `80`, but it doesn't work.

Fix it. Do not delete or recreate the Service, and keep its port `80`.

<details>
<summary>Hint</summary>

Without a selector, somebody has to write the endpoints. `kubectl -n j-legacy get endpoints,svc` and `kubectl get node -o wide`.

</details>

<details>
<summary>Show solution</summary>

```bash
ip=$(kubectl get node cka-control-plane -o jsonpath='{.status.addresses[?(@.type=="InternalIP")].address}')
kubectl apply -f - <<EOF
apiVersion: v1
kind: Endpoints
metadata: {name: legacy-web, namespace: j-legacy}
subsets:
  - addresses: [{ip: $ip}]
    ports: [{port: 9999}]
EOF
kubectl -n j-legacy patch svc legacy-web --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":9999}]'
```

</details>
