source /questions/_shared/exam.sh
fresh_ns certs-55
kubectl delete csr certs-55-suspicious --ignore-not-found
node_sh <<'SH'
req=$(openssl req -new -newkey rsa:2048 -nodes -keyout /tmp/s.key -subj /CN=root-ish 2>/dev/null | base64 -w0)
printf 'apiVersion: certificates.k8s.io/v1\nkind: CertificateSigningRequest\nmetadata: {name: certs-55-suspicious}\nspec:\n  request: %s\n  signerName: kubernetes.io/kube-apiserver-client\n  usages: [client auth]\n' "$req" | kubectl apply -f -
SH
