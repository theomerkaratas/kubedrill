source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np26
fresh_dir /course/np26
pod np26 client "app: client" 80
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: api
  namespace: np26
  labels: {app: api}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: public
      image: busybox:1.36
      command: ["sh", "-c", "mkdir /www && echo ok > /www/index.html && exec httpd -f -p 8081 -h /www"]
      ports: [{name: public, containerPort: 8081}]
    - name: debug
      image: busybox:1.36
      command: ["sh", "-c", "mkdir /www && echo ok > /www/index.html && exec httpd -f -p 9999 -h /www"]
EOF
wait_pods np26
