source /questions/_shared/learn.sh
fresh_ns kz70
fresh_dir /course/kz70
put /course/kz70/app/kustomization.yaml <<'YAML'
namespace: kz70
resources:
  - deployment.yaml
  - service.yaml
YAML
put /course/kz70/app/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 1
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          env:
            - {name: MODE, value: normal}
            - {name: DEBUG, value: "true"}
YAML
put /course/kz70/app/service.yaml <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  selector: {app: web}
  ports:
    - {name: http, port: 80}
YAML
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
kubectl apply -k /course/kz70/app
kubectl -n kz70 create deployment keep-me --image=nginx:1.27-alpine'
