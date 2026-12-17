source /questions/_shared/exam.sh
fresh_ns i-coral
fresh_dir /course/sim-i/7
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: coral-pod, namespace: i-coral, labels: {app: coral}}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: busybox:1.36
      command: [sh, -c, 'mkdir /www && echo coral > /www/index.html && exec httpd -f -p 5000 -h /www']
---
apiVersion: v1
kind: Service
metadata: {name: coral-svc, namespace: i-coral}
spec:
  selector: {app: corall}
  ports: [{port: 5000, targetPort: 500}]
YAML
node_sh <<'SH'
cat > /course/sim-i/7/ingress.yaml <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: coral-ing
  namespace: i-coral
spec:
  rules:
    - host: coral.kubedrill.localhost
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: coral-service
                port:
                  number: 80
YAML
kubectl apply -f /course/sim-i/7/ingress.yaml
SH
