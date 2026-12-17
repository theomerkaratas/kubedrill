source /questions/_shared/exam.sh
fresh_ns j-legacy
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: legacy-server, namespace: j-legacy}
spec:
  hostNetwork: true
  nodeName: cka-control-plane
  terminationGracePeriodSeconds: 1
  tolerations: [{operator: Exists}]
  containers:
    - name: web
      image: busybox:1.36
      command: [sh, -c, 'mkdir /www && echo legacy-ok > /www/index.html && exec httpd -f -p 9999 -h /www']
---
apiVersion: v1
kind: Service
metadata: {name: legacy-web, namespace: j-legacy}
spec:
  ports: [{port: 80, targetPort: 9998}]
---
apiVersion: v1
kind: Endpoints
metadata: {name: legacy-web, namespace: j-legacy}
subsets:
  - addresses: [{ip: 10.255.255.1}]
    ports: [{port: 9998}]
YAML
kubectl -n j-legacy wait --for=condition=Ready pod/legacy-server --timeout=180s
