source /questions/_shared/exam.sh
fresh_ns troubleshoot-51
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: gate, namespace: troubleshoot-51}
spec:
  containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: k, mountPath: /keys}]}]
  volumes: [{name: k, secret: {secretName: gate-keys}}]
YAML
