source /questions/_shared/exam.sh
as='-n f-secure --as=system:serviceaccount:f-secure:rotator'
run "It can get api-token" "kubectl auth can-i get secrets/api-token $as"
run "It can update api-token" "kubectl auth can-i update secrets/api-token $as"
run "It cannot get db-root" "kubectl -n f-secure get sa rotator >/dev/null && ! kubectl auth can-i get secrets/db-root $as"
run "It cannot list Secrets" "kubectl -n f-secure get sa rotator >/dev/null && ! kubectl auth can-i list secrets $as"
