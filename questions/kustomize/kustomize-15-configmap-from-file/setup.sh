kubectl delete namespace k-landing --ignore-not-found --timeout=120s
kubectl create namespace k-landing
on "$CONTROLPLANE" 'rm -rf /course/k15 && mkdir -p /course/k15'
put /course/k15/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: landing
  labels:
    app: landing
spec:
  replicas: 1
  selector:
    matchLabels:
      app: landing
  template:
    metadata:
      labels:
        app: landing
    spec:
      containers:
        - name: nginx
          image: nginx:1.27-alpine
          ports:
            - containerPort: 80
          volumeMounts:
            - name: html
              mountPath: /usr/share/nginx/html
      volumes:
        - name: html
          configMap:
            name: landing-page
EOF
put /course/k15/index.html <<'EOF'
<h1>We launch on Friday</h1>
EOF
put /course/k15/kustomization.yaml <<'EOF'
namespace: k-landing
resources:
  - deployment.yaml
EOF
