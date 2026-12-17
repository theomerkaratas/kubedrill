source /questions/_shared/learn.sh
check "san.txt has the full service name" file_is /course/ct04/san.txt 'kubernetes.default.svc.cluster.local'
