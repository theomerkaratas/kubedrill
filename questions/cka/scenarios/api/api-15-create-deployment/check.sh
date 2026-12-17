source /questions/_shared/learn.sh
check "Deployment from-curl exists" kubectl -n api15 get deployment from-curl
