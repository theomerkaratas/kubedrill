source /questions/_shared/exam.sh
run "Can update feature-flags" 'kubectl auth can-i update configmaps/feature-flags -n rbac-44 --as=ops-ece'
run "Cannot update another" '! kubectl auth can-i update configmaps/other -n rbac-44 --as=ops-ece'
