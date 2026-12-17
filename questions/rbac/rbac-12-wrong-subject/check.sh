source /questions/_shared/learn.sh
can() { kubectl -n rb12 auth can-i list pods --as=system:serviceaccount:rb12:deployer; }
check "deployer can list Pods" can
