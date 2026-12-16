has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "Namespace cert-manager exists" kubectl get namespace cert-manager
check "Release cert-manager is deployed with chart v1.16.2" has_chart cert-manager cert-manager cert-manager-v1.16.2
check "Release was installed with crds.enabled=true" uses_value cert-manager cert-manager '"crds":{"enabled":true}'
check "The file contains crlDistributionPoints" on "$CONTROLPLANE" 'grep -q crlDistributionPoints /course/1/cluster-issuer.yaml'
crl=$(kubectl get clusterissuer selfsigned-issuer -o jsonpath='{.spec.selfSigned.crlDistributionPoints[0]}' 2>/dev/null)
check "ClusterIssuer selfsigned-issuer exists with the CRL distribution point" test "$crl" = http://example.com/crl
