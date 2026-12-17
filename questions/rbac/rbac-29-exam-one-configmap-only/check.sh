source /questions/_shared/exam.sh
soon "Can update feature-flags" 'kubectl auth can-i update configmaps/feature-flags -n rx-flags --as=system:serviceaccount:rx-flags:toggler'
run "Cannot update another ConfigMap" '! kubectl auth can-i update configmaps/payments -n rx-flags --as=system:serviceaccount:rx-flags:toggler'
