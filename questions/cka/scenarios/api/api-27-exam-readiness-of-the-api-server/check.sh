source /questions/_shared/exam.sh
run "The verbose report is saved" "grep -q 'etcd ok' /course/api-27/readyz && grep -q 'readyz check passed' /course/api-27/readyz"
