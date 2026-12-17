source /questions/_shared/learn.sh
sg() { [ "$(kubectl get csr ct07-user -o jsonpath='{.spec.signerName}')" = kubernetes.io/kube-apiserver-client ]; }
check "CSR ct07-user exists for the client signer" sg
