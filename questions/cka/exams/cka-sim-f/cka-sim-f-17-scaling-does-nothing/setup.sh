source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_cluster kube-scale
on kube-scale 'set -e
img=$(kubeadm config images list 2>/dev/null | grep pause)
kubectl create namespace f-scale
for i in $(seq 30); do kubectl -n f-scale get serviceaccount default >/dev/null 2>&1 && break; sleep 2; done
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: edge-proxy, namespace: f-scale}
spec:
  replicas: 1
  selector: {matchLabels: {app: edge-proxy}}
  template:
    metadata: {labels: {app: edge-proxy}}
    spec:
      tolerations: [{operator: Exists}]
      containers:
        - name: proxy
          image: "$img"
YAML
kubectl -n f-scale rollout status deployment edge-proxy --timeout=180s
m=/etc/kubernetes/manifests/kube-controller-manager.yaml
sed -E "s|^( *- )kube-controller-manager$|\1kube-contro1ler-manager|" $m > /tmp/kcm.yaml && cat /tmp/kcm.yaml > $m
grep -q kube-contro1ler-manager $m
# Carry on as soon as the controller-manager has stopped running.
for i in $(seq 40); do pgrep -x kube-controller >/dev/null || break; sleep 1; done'
