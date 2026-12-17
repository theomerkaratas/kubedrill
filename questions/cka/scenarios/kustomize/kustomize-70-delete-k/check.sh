source /questions/_shared/learn.sh
gone() { [ -z "$(kubectl -n kz70 get deploy/web svc/web -o name --ignore-not-found)" ]; }
check "Deployment and Service web are gone" gone
check "keep-me is still there" kubectl -n kz70 get deploy keep-me
