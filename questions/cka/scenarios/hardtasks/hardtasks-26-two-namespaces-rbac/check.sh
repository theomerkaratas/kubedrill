source /questions/_shared/exam.sh
run "It can list Pods in the target" 'kubectl auth can-i list pods -n hardtasks-26-target --as=system:serviceaccount:hardtasks-26:scanner'
run "It cannot list Pods at home" '! kubectl auth can-i list pods -n hardtasks-26 --as=system:serviceaccount:hardtasks-26:scanner'
