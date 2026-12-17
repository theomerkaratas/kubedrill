source /questions/_shared/exam.sh
soon "The entry is in /etc/hosts" 'kubectl -n pods-34 exec legacy -- cat /etc/hosts | grep -E "10.77.0.9.*erp.internal"'
