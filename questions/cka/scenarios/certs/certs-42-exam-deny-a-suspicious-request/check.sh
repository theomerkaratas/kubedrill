source /questions/_shared/exam.sh
soon "cx-root is denied" 'kubectl get csr cx-root -o jsonpath="{.status.conditions[*].type}" | grep -q Denied'
soon "cx-emre is approved" 'kubectl get csr cx-emre -o jsonpath="{.status.conditions[*].type}" | grep -q Approved'
