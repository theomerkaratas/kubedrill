source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
kubectl delete namespace team-draco --ignore-not-found --timeout=180s
new_node node01
