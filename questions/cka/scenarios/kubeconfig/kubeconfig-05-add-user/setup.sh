source /questions/_shared/learn.sh
fresh_ns kc05
fresh_dir /course/kc05
on "$CONTROLPLANE" 'cp /etc/kubernetes/admin.conf /course/kc05/config
export KUBECONFIG=/course/kc05/config
kubectl config rename-context $(kubectl config current-context) admin
kubectl config set-context staging --cluster=$(kubectl config view -o jsonpath="{.clusters[0].name}") --user=$(kubectl config view -o jsonpath="{.users[0].name}") --namespace=staging
kubectl config set-context old --cluster=gone --user=nobody'
