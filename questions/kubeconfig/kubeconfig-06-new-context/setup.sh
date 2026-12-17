source /questions/_shared/learn.sh
fresh_ns kc06
fresh_dir /course/kc06
on "$CONTROLPLANE" 'cp /etc/kubernetes/admin.conf /course/kc06/config
export KUBECONFIG=/course/kc06/config
kubectl config rename-context $(kubectl config current-context) admin
kubectl config set-context staging --cluster=$(kubectl config view -o jsonpath="{.clusters[0].name}") --user=$(kubectl config view -o jsonpath="{.users[0].name}") --namespace=staging
kubectl config set-context old --cluster=gone --user=nobody'
on "$CONTROLPLANE" 'kubectl --kubeconfig /course/kc06/config config set-credentials ci-bot --token=x'
