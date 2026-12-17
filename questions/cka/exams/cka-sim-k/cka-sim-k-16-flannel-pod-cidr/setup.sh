source /questions/_shared/exam.sh
kubectl delete namespace k-flannel --ignore-not-found --timeout=180s
fresh_dir /course/sim-k/16
put /course/sim-k/16/kube-flannel.yml <<'YAML'
apiVersion: v1
kind: Namespace
metadata:
  name: k-flannel
---
apiVersion: v1
kind: ConfigMap
metadata:
  name: kube-flannel-cfg
  namespace: k-flannel
data:
  net-conf.json: |
    {
      "Network": "10.244.0.0/16",
      "Backend": {
        "Type": "vxlan"
      }
    }
---
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: kube-flannel-ds
  namespace: k-flannel
spec:
  selector:
    matchLabels:
      app: flannel
  template:
    metadata:
      labels:
        app: flannel
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: kube-flannel
          image: busybox:1.36
          command: [sleep, infinity]
          volumeMounts:
            - name: cfg
              mountPath: /etc/kube-flannel
      volumes:
        - name: cfg
          configMap:
            name: kube-flannel-cfg
YAML
