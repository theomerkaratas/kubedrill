source /questions/_shared/exam.sh
fresh_dir /course/certs-42
node_sh <<'KUBEDRILL_SETUP'
openssl req -newkey rsa:2048 -nodes -subj /CN=emre -keyout /course/certs-42/emre.key -out /tmp/kd.csr 2>/dev/null
kubectl delete csr cx-emre --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata: {name: cx-emre}
spec:
  request: $(base64 -w0 < /tmp/kd.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF
openssl req -newkey rsa:2048 -nodes -subj /O=system:masters/CN=ops -keyout /course/certs-42/ops.key -out /tmp/kd.csr 2>/dev/null
kubectl delete csr cx-root --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata: {name: cx-root}
spec:
  request: $(base64 -w0 < /tmp/kd.csr)
  signerName: kubernetes.io/kube-apiserver-client
  usages: [client auth]
EOF
KUBEDRILL_SETUP
