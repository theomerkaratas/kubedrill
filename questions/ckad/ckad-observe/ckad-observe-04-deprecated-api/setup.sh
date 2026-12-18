source /questions/_shared/exam.sh
fresh_ns ckad-deprecated-api
fresh_dir /course/ckad/deprecated-api
put /course/ckad/deprecated-api/cronjob.yaml <<'YAML'
apiVersion: batch/v1beta1
kind: CronJob
metadata:
  name: nightly
  namespace: ckad-deprecated-api
spec:
  schedule: "0 2 * * *"
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
            - name: nightly
              image: busybox:1.36
              command: ["echo", "nightly run"]
YAML
put /course/ckad/deprecated-api/ingress.yaml <<'YAML'
apiVersion: networking.k8s.io/v1beta1
kind: Ingress
metadata:
  name: docs
  namespace: ckad-deprecated-api
spec:
  rules:
    - host: docs.example.com
      http:
        paths:
          - path: /docs
            backend:
              serviceName: docs
              servicePort: 80
YAML
