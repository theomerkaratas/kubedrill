source /questions/_shared/exam.sh
eq "Deployments" jx-count resourcequota/objects '{.spec.hard.count/deployments\.apps}' 3
soon "NodePort Services are rejected" '! kubectl -n jx-count create service nodeport t --tcp=80:80 --dry-run=server'
