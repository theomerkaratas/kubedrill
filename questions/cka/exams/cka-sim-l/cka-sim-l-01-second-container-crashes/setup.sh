source /questions/_shared/exam.sh
fresh_ns l-kiosk
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: kiosk, namespace: l-kiosk, labels: {app: kiosk}}
spec:
  terminationGracePeriodSeconds: 1
  initContainers:
    - name: prepare
      image: busybox:1.36
      command: [sh, -c, 'touch /logs/access.txt']
      volumeMounts: [{name: logs, mountPath: /logs}]
  containers:
    - name: web
      image: nginx:1.27-alpine
      volumeMounts: [{name: logs, mountPath: /var/log/nginx}]
    - name: logs
      image: busybox:1.36
      command: [sh, -c, 'exec tail -n +1 -f /var/log/nginx/acess.txt']
      volumeMounts: [{name: logs, mountPath: /var/log/nginx}]
  volumes:
    - name: logs
      emptyDir: {}
---
apiVersion: v1
kind: Service
metadata: {name: kiosk, namespace: l-kiosk}
spec:
  type: NodePort
  selector: {app: kiosk}
  ports: [{port: 80, targetPort: 80, nodePort: 31861}]
YAML
