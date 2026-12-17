source /questions/_shared/learn.sh
p() { file_is /course/nd07/pods.txt "$(kubectl get node cka-worker -o jsonpath='{.status.allocatable.pods}')"; }
check "pods.txt has the allocatable Pod count" p
