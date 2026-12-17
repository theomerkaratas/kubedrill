source /questions/_shared/exam.sh
soon "Cannot delete Pods" '! kubectl auth can-i delete pods -n rx-audit --as=system:serviceaccount:rx-audit:reporter'
run "Can still list Pods" 'kubectl auth can-i list pods -n rx-audit --as=system:serviceaccount:rx-audit:reporter'
