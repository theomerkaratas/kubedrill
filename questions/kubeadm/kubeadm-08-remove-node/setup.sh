source /questions/_shared/nodes.sh
kubectl delete namespace k8s-maint --ignore-not-found --timeout=120s
new_node node01
echo "Joining node01 to the cluster"
join=$(on "$CONTROLPLANE" 'kubeadm token create --ttl 15m --print-join-command')
on node01 "$join >/var/log/kubeadm-join.log 2>&1" || { on node01 'tail -n 30 /var/log/kubeadm-join.log'; false; }
for i in $(seq 40); do
  [ "$(kubectl get node node01 -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}' 2>/dev/null)" = True ] && break
  sleep 3
done
kubectl create namespace k8s-maint
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: report
  namespace: k8s-maint
spec:
  replicas: 3
  selector:
    matchLabels:
      app: report
  template:
    metadata:
      labels:
        app: report
    spec:
      terminationGracePeriodSeconds: 2
      affinity:
        nodeAffinity:
          preferredDuringSchedulingIgnoredDuringExecution:
            - weight: 100
              preference:
                matchExpressions:
                  - key: kubernetes.io/hostname
                    operator: In
                    values: [node01]
      containers:
        - name: web
          image: nginx:1.27-alpine
          volumeMounts:
            - name: scratch
              mountPath: /scratch
      volumes:
        - name: scratch
          emptyDir: {}
EOF
kubectl -n k8s-maint rollout status deployment/report --timeout=240s
