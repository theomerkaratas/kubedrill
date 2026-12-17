source /questions/_shared/exam.sh
check "fixed is deployed" deployed helm-106 fixed
run "Chart version is 0.2.0" 'helm list -n helm-106 -o json | grep -q "hello-0.2.0"'
