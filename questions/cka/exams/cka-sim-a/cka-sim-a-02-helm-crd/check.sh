source /questions/_shared/learn.sh
check "Release cert-operator is deployed in cert-system" deployed cert-system cert-operator
check "The CRD is installed" kubectl get crd certissuers.lab.kubedrill.io
value() { [ "$(kubectl get certissuers.lab.kubedrill.io internal-ca -o jsonpath='{.spec.renewBeforeDays}')" = '15' ]; }
check "CertIssuer internal-ca exists with renewBeforeDays: 15" value
