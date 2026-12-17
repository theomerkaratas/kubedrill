source /questions/_shared/exam.sh
run "New address" "kubectl config --kubeconfig=/course/kubeconfig-27/config view -o jsonpath='{.clusters[?(@.name==\"ankara\")].cluster.server}' | grep -qx https://10.30.0.99:6443"
