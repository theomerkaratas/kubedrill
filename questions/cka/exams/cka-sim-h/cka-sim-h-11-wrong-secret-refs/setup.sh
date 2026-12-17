source /questions/_shared/exam.sh
fresh_ns h-records
kubectl -n h-records create secret generic records-root --from-literal=password=r00t
kubectl -n h-records create secret generic records-app --from-literal=database=records --from-literal=username=clerk --from-literal=password=s3cret
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: records-db, namespace: h-records}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: records-db}}
  template:
    metadata: {labels: {app: records-db}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: db
          image: busybox:1.36
          command: [sh, -c, 'sleep infinity']
          env:
            - name: STORE_ROOT_PASSWORD
              valueFrom: {secretKeyRef: {name: records-rooot, key: password}}
            - name: STORE_NAME
              valueFrom: {secretKeyRef: {name: records-app, key: db}}
            - name: STORE_USER
              valueFrom: {secretKeyRef: {name: records-app, key: user}}
            - name: STORE_PASSWORD
              valueFrom: {secretKeyRef: {name: records-app, key: password}}
YAML
