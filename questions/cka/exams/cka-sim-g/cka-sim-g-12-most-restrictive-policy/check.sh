source /questions/_shared/exam.sh
run "The right policy is applied" 'kubectl -n g-backend-api get netpol backend-access-b'
gone "policy-a is not applied" g-backend-api netpol/backend-access-a
gone "policy-c is not applied" g-backend-api netpol/backend-access-c
