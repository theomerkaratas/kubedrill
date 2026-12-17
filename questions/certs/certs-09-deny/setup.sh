source /questions/_shared/learn.sh
fresh_ns ct09
fresh_dir /course/ct09
kubectl delete csr ct09-user --ignore-not-found
on "$CONTROLPLANE" 'cd /course/ct09; openssl genrsa -out user.key 2048 2>/dev/null; openssl req -new -key user.key -subj /CN=omar -out user.csr'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: ct09-user
spec:
  request: $(base64 -w0 /course/ct09/user.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF'
