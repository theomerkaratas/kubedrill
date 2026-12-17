source /questions/_shared/exam.sh
fresh_ns k-search
fresh_dir /course/sim-k/13
put /course/sim-k/13/search-app.yaml <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: search-app
  namespace: k-search
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'while true; do echo "$(date) query served" >> /var/log/search-app.log; sleep 3; done']
YAML
node_sh <<'SH'
kubectl apply -f /course/sim-k/13/search-app.yaml
SH
