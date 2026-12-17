source /questions/_shared/exam.sh
fresh_ns security-36
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: strict, namespace: security-36}
spec:
  terminationGracePeriodSeconds: 1
  securityContext: {runAsNonRoot: true}
  containers: [{name: c, image: "busybox:1.36", command: [sleep, infinity]}]
YAML
