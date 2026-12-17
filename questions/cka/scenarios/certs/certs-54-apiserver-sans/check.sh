source /questions/_shared/exam.sh
run "The SANs are saved" 'grep -q "DNS:kubernetes.default.svc" /course/certs/54/sans.txt'
