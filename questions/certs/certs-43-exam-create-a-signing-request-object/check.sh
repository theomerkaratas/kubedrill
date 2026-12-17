source /questions/_shared/exam.sh
eq "Signer" default csr/cx-selin '{.spec.signerName}' kubernetes.io/kube-apiserver-client
eq "Lifetime" default csr/cx-selin '{.spec.expirationSeconds}' 86400
eq "Not approved" default csr/cx-selin '{.status.conditions}' ''
