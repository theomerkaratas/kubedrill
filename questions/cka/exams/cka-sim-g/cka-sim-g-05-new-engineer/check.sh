source /questions/_shared/exam.sh
like "The request is approved" default csr/lena-engineer '{.status.conditions[*].type}' Approved
soon "A certificate was issued" '[ -n "$(kubectl get csr lena-engineer -o jsonpath="{.status.certificate}")" ]'
run "lena can create Pods in g-dev" 'kubectl auth can-i create pods -n g-dev --as=lena'
run "lena can update and delete them" 'kubectl auth can-i update pods -n g-dev --as=lena && kubectl auth can-i delete pods -n g-dev --as=lena'
run "lena cannot create Pods elsewhere" 'kubectl -n g-dev get role engineer >/dev/null && ! kubectl auth can-i create pods -n default --as=lena'
