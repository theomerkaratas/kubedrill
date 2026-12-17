source /questions/_shared/learn.sh
fresh_ns ct08
fresh_dir /course/ct08
kubectl delete csr ct08-user --ignore-not-found
on "$CONTROLPLANE" 'cd /course/ct08; openssl genrsa -out user.key 2048 2>/dev/null; openssl req -new -key user.key -subj /CN=omar -out user.csr'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: ct08-user
spec:
  request: $(base64 -w0 /course/ct08/user.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF'
