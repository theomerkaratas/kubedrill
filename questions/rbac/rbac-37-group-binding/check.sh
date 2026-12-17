source /questions/_shared/exam.sh
run "Interns can list Pods here" 'kubectl auth can-i list pods -n rbac-37 --as=x --as-group=interns'
run "But not in kube-system" '! kubectl auth can-i list pods -n kube-system --as=x --as-group=interns'
