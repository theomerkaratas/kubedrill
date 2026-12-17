source /questions/_shared/learn.sh
fresh_ns nd02
fresh_dir /course/nd02
on "$CONTROLPLANE" 'cat > /etc/kubernetes/manifests/nd02-ghost.yaml <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: nd02-ghost
  namespace: default
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
EOF'
for i in $(seq 60); do kubectl get pod nd02-ghost-cka-control-plane >/dev/null 2>&1 && break; sleep 2; done
