source /questions/_shared/learn.sh
fresh_ns ct10
fresh_dir /course/ct10
kubectl delete csr ct10-user --ignore-not-found
on "$CONTROLPLANE" 'cd /course/ct10; openssl genrsa -out user.key 2048 2>/dev/null; openssl req -new -key user.key -subj /CN=omar -out user.csr'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: ct10-user
spec:
  request: $(base64 -w0 /course/ct10/user.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF'
kubectl certificate approve ct10-user
for i in $(seq 30); do [ -n "$(kubectl get csr ct10-user -o jsonpath='{.status.certificate}')" ] && break; sleep 2; done
