source /questions/_shared/exam.sh
fresh_ns troubleshoot-54
kubectl -n troubleshoot-54 create configmap mail --from-literal=smtp_host=mail.local
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: mailer, namespace: troubleshoot-54}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      env: [{name: SMTP, valueFrom: {configMapKeyRef: {name: mail, key: smtp_hots}}}]
YAML
