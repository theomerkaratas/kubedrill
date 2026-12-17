source /questions/_shared/exam.sh
soon "The label is readable" 'kubectl -n volume-44 exec self -- cat /etc/podinfo/labels | grep -q "flavor=\"vanilla\""'
