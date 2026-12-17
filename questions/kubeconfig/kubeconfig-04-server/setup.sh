source /questions/_shared/learn.sh
fresh_ns kc04
fresh_dir /course/kc04
on "$CONTROLPLANE" 'cp /etc/kubernetes/admin.conf /course/kc04/config
export KUBECONFIG=/course/kc04/config
kubectl config rename-context $(kubectl config current-context) admin
kubectl config set-context staging --cluster=$(kubectl config view -o jsonpath="{.clusters[0].name}") --user=$(kubectl config view -o jsonpath="{.users[0].name}") --namespace=staging
kubectl config set-context old --cluster=gone --user=nobody'
