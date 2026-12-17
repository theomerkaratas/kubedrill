source /questions/_shared/exam.sh
run "Helm knows the Job as a pre-install hook" 'helm get hooks web -n sc104-hooks-1 | grep -Eq "helm.sh/hook.?: *.?pre-install"'
eq "The Job web-migrate succeeded" sc104-hooks-1 job/web-migrate '{.status.succeeded}' 1
run "The release is deployed" 'helm status web -n sc104-hooks-1 | grep -q "STATUS: deployed"'
