source /questions/_shared/exam.sh
fresh_dir /course/certs-41
node_sh <<'KUBEDRILL_SETUP'
openssl req -newkey rsa:2048 -nodes -subj /CN=deniz -keyout /course/certs-41/deniz.key -out /tmp/kd.csr 2>/dev/null
kubectl delete csr cx-deniz --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata: {name: cx-deniz}
spec:
  request: $(base64 -w0 < /tmp/kd.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF
KUBEDRILL_SETUP
