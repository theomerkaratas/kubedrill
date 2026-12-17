# Build a kubeconfig for a pipeline

An external pipeline needs access to Namespace `hard-onboard`.

1. Create ServiceAccount `shipper` in that Namespace
2. It may `get` and `list` Pods and read their logs there, and nothing else
3. Write a self-contained kubeconfig to `/course/hard/1/shipper.kubeconfig` which authenticates as that ServiceAccount, verifies the API server certificate, and uses Namespace `hard-onboard` by default

The pipeline has only that one file.

<details>
<summary>Hint</summary>

`kubectl create token`, and `kubectl config set-cluster --embed-certs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-onboard create serviceaccount shipper
kubectl -n hard-onboard create role shipper --verb=get,list --resource=pods
kubectl -n hard-onboard create role shipper-logs --verb=get --resource=pods/log
kubectl -n hard-onboard create rolebinding shipper --role=shipper --serviceaccount=hard-onboard:shipper
kubectl -n hard-onboard create rolebinding shipper-logs --role=shipper-logs --serviceaccount=hard-onboard:shipper
f=/course/hard/1/shipper.kubeconfig
server=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
kubectl --kubeconfig $f config set-cluster lab --server=$server --certificate-authority=/etc/kubernetes/pki/ca.crt --embed-certs
kubectl --kubeconfig $f config set-credentials shipper --token=$(kubectl -n hard-onboard create token shipper --duration=24h)
kubectl --kubeconfig $f config set-context shipper --cluster=lab --user=shipper --namespace=hard-onboard
kubectl --kubeconfig $f config use-context shipper
```

</details>
