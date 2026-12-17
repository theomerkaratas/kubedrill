source /questions/_shared/learn.sh
fresh_ns kc09
fresh_dir /course/kc09
on "$CONTROLPLANE" 'cp /etc/kubernetes/admin.conf /course/kc09/config
export KUBECONFIG=/course/kc09/config
kubectl config rename-context $(kubectl config current-context) admin
kubectl config set-context staging --cluster=$(kubectl config view -o jsonpath="{.clusters[0].name}") --user=$(kubectl config view -o jsonpath="{.users[0].name}") --namespace=staging
kubectl config set-context old --cluster=gone --user=nobody'
