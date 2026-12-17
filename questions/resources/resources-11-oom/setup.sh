source /questions/_shared/exam.sh
fresh_ns resources-11
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: cruncher, namespace: resources-11}
spec:
  strategy: {type: Recreate}
  selector: {matchLabels: {app: cruncher}}
  template:
    metadata: {labels: {app: cruncher}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: c
          image: busybox:1.36
          command: [sh, -c, 'x=\$(head -c 30000000 /dev/zero | tr "\\\\0" a); sleep infinity']
          resources: {limits: {memory: 12Mi}}
YAML
