source /questions/_shared/learn.sh
fresh_ns sc04
fresh_dir /course/sc04
put /course/sc04/pod.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: orphan
  namespace: sc04
spec:
  schedulerName: nobody
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
EOF
on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl apply -f /course/sc04/pod.yaml'
