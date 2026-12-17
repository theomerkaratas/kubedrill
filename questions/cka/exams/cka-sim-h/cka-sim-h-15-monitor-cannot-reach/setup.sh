source /questions/_shared/exam.sh
fresh_ns h-orchid
kubectl -n h-orchid run orchid-app --image=nginx:1.27-alpine --labels=app=orchid
kubectl -n h-orchid create service clusterip orchid-svc --tcp=8088:8088
kubectl -n h-orchid set selector service orchid-svc app=orchid
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: orchid-probe, namespace: h-orchid}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: probe
      image: busybox:1.36
      command: [sh, -c, 'while true; do wget -q -T 3 -O /dev/null http://orchid-svc && echo "OK orchid-svc" || echo "ERROR cannot reach http://orchid-svc"; sleep 5; done']
YAML
