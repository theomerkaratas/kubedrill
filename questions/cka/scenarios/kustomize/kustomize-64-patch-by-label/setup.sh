source /questions/_shared/learn.sh
fresh_ns kz64
fresh_dir /course/kz64
put /course/kz64/app/kustomization.yaml <<'YAML'
namespace: kz64
resources: [orders.yaml, billing.yaml, site.yaml]
YAML
put /course/kz64/app/orders.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: orders
  labels: {tier: backend}
spec:
  replicas: 1
  selector:
    matchLabels: {app: orders}
  template:
    metadata:
      labels: {app: orders}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          env:
            - {name: MODE, value: normal}
            - {name: DEBUG, value: "true"}
YAML
put /course/kz64/app/billing.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: billing
  labels: {tier: backend}
spec:
  replicas: 1
  selector:
    matchLabels: {app: billing}
  template:
    metadata:
      labels: {app: billing}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          env:
            - {name: MODE, value: normal}
            - {name: DEBUG, value: "true"}
YAML
put /course/kz64/app/site.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: site
  labels: {tier: frontend}
spec:
  replicas: 1
  selector:
    matchLabels: {app: site}
  template:
    metadata:
      labels: {app: site}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          env:
            - {name: MODE, value: normal}
            - {name: DEBUG, value: "true"}
YAML
