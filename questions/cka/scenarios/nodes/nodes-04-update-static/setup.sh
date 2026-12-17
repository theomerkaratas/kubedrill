source /questions/_shared/learn.sh
fresh_ns nd04
fresh_dir /course/nd04
on "$CONTROLPLANE" 'rm -f /etc/kubernetes/manifests/nd04-tool.yaml'
for i in $(seq 60); do [ -z "$(kubectl get pod nd04-tool-cka-control-plane --ignore-not-found -o name)" ] && break; sleep 2; done
on "$CONTROLPLANE" 'cat > /etc/kubernetes/manifests/nd04-tool.yaml <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: nd04-tool
  namespace: default
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
EOF'
for i in $(seq 60); do kubectl get pod nd04-tool-cka-control-plane >/dev/null 2>&1 && break; sleep 2; done
