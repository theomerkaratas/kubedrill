source /questions/_shared/constraint.sh
fresh_ns wiki
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: wiki-pages, namespace: wiki}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 50Mi}}
YAML
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: wiki
  namespace: wiki
spec:
  replicas: 1
  selector:
    matchLabels: {app: wiki}
  template:
    metadata:
      labels: {app: wiki}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          volumeMounts:
            - {name: pages, mountPath: /srv/pages}
      volumes:
        - name: pages
          emptyDir: {}
YAML
kubectl -n wiki rollout status deploy/wiki --timeout=180s
freeze t20p pvc/wiki-pages wiki '{.metadata.uid} {.spec.resources} {.spec.accessModes}'
freeze t20d deploy/wiki wiki '{.metadata.uid} {.spec.template.spec.containers[0].volumeMounts}'
