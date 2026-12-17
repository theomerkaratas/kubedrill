source /questions/_shared/exam.sh
run "The SANs are in the file" "grep -q 'DNS:kubernetes.default.svc' /course/certs-44/san"
