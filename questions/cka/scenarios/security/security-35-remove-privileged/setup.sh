source /questions/_shared/exam.sh
fresh_ns security-35
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: scraper, namespace: security-35}
spec:
  selector: {matchLabels: {app: scraper}}
  template:
    metadata: {labels: {app: scraper}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - {name: c, image: "busybox:1.36", command: [sleep, infinity], securityContext: {privileged: true}}
YAML
