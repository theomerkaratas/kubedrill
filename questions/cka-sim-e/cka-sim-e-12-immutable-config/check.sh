source /questions/_shared/exam.sh
eq "The ConfigMap allows only TLSv1.3" e-edge configmap/edge-config '{.data.TLS_PROTOCOLS}' TLSv1.3
eq "It is still immutable" e-edge configmap/edge-config '{.immutable}' true
soon "The running Pod sees the new value" '[ "$(kubectl -n e-edge exec deploy/edge -- printenv TLS_PROTOCOLS)" = TLSv1.3 ]'
