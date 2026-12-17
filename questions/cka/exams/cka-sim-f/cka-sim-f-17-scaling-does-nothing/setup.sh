source /questions/_shared/exam.sh
fresh_ns f-scale
kubectl apply -f - <<'YAML'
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
          image: nginx:1.27-alpine
YAML
kubectl -n f-scale rollout status deployment edge-proxy --timeout=180s
on "$CONTROLPLANE" 'mkdir -p /var/lib/kubedrill/heal
  m=/etc/kubernetes/manifests/kube-controller-manager.yaml
  cp $m /var/lib/kubedrill/heal/kube-controller-manager.yaml
  sed -E "s|^( *- )kube-controller-manager$|\1kube-contro1ler-manager|" $m > /tmp/kcm.yaml && cat /tmp/kcm.yaml > $m
  grep -q kube-contro1ler-manager $m'
# Carry on as soon as the controller-manager has stopped running.
on "$CONTROLPLANE" 'for i in $(seq 40); do pgrep -x kube-controller >/dev/null || break; sleep 1; done'
