source /questions/_shared/exam.sh
run "The restored data contains the key" 'grep -raq /billing/customers /var/lib/etcd-lab-recovered/member'
