# Onboard a user with a client certificate

Developer `mira` joins the team.

1. Create a private key at `/course/hard/2/mira.key` and have the cluster issue a client certificate for user `mira` through a CertificateSigningRequest named `mira`
2. Store the issued certificate at `/course/hard/2/mira.crt`
3. Allow user `mira` to manage Deployments (get, list, create, update, delete) in Namespace `hard-csr` only

**Constraints**
- Do **not** sign anything with `/etc/kubernetes/pki/ca.key` yourself

<details>
<summary>Hint</summary>

The signer is `kubernetes.io/kube-apiserver-client`. The request field is the CSR in base64, on one line.

</details>

<details>
<summary>Show solution</summary>

```bash
openssl genrsa -out /course/hard/2/mira.key 2048
openssl req -new -key /course/hard/2/mira.key -subj "/CN=mira" -out /course/hard/2/mira.csr
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: mira
spec:
  request: $(base64 -w0 < /course/hard/2/mira.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF
kubectl certificate approve mira
for i in $(seq 30); do c=$(kubectl get csr mira -o jsonpath='{.status.certificate}'); [ -n "$c" ] && break; sleep 2; done
echo "$c" | base64 -d > /course/hard/2/mira.crt
kubectl -n hard-csr create role deploy-manager --verb=get,list,create,update,delete --resource=deployments.apps
kubectl -n hard-csr create rolebinding mira --role=deploy-manager --user=mira
```

</details>
