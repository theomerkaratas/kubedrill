# A new colleague

A private key and CSR for user `mira` are in `/course/hardtasks/28` (`mira.key`, `mira.csr`). Get the request signed through the Kubernetes API (CertificateSigningRequest `hardtasks-28`), save the certificate as `/course/hardtasks/28/mira.crt`, and let `mira` list Pods in Namespace `hardtasks-28`.

<details>
<summary>Hint</summary>

Docs: "Issue a certificate for a Kubernetes API client using a CertificateSigningRequest".

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata: {name: hardtasks-28}
spec:
  request: $(base64 -w0 /course/hardtasks/28/mira.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
YAML
kubectl certificate approve hardtasks-28
for i in $(seq 30); do c=$(kubectl get csr hardtasks-28 -o jsonpath='{.status.certificate}'); [ -n "$c" ] && break; sleep 1; done
echo "$c" | base64 -d > /course/hardtasks/28/mira.crt
kubectl -n hardtasks-28 create role pod-list --verb=list --resource=pods
kubectl -n hardtasks-28 create rolebinding pod-list --role=pod-list --user=mira
```

</details>
