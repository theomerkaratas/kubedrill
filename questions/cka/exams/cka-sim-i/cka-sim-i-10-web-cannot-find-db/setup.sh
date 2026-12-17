source /questions/_shared/exam.sh
fresh_ns i-bistro
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: menu-db, namespace: i-bistro}
spec:
  replicas: 1
  selector: {matchLabels: {app: menu-db}}
  template:
    metadata: {labels: {app: menu-db}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: db
          image: busybox:1.36
          command: [sh, -c, 'mkdir /www && exec httpd -f -p 3306 -h /www']
---
apiVersion: v1
kind: Service
metadata: {name: menu-db, namespace: i-bistro}
spec:
  selector: {app: menu-db}
  ports: [{port: 3306}]
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: menu-web, namespace: i-bistro}
spec:
  replicas: 1
  selector: {matchLabels: {app: menu-web}}
  template:
    metadata: {labels: {app: menu-web}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: web
          image: nginx:1.27-alpine
          env:
            - {name: DB_HOST, value: menu-mysql}
            - {name: DB_PORT, value: "3360"}
          readinessProbe:
            periodSeconds: 3
            exec:
              command: [sh, -c, 'nc -z -w 2 "$DB_HOST" "$DB_PORT"']
YAML
