source /questions/_shared/exam.sh
soon "Can list nodes" 'kubectl auth can-i list nodes --as=system:serviceaccount:rx-mon:inventory'
run "Cannot delete nodes" '! kubectl auth can-i delete nodes --as=system:serviceaccount:rx-mon:inventory'
