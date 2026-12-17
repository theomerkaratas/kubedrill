source /questions/_shared/exam.sh
put /etc/kubernetes/manifests/audit-agent.yaml <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: audit-agent
  namespace: default
spec:
  terminationGracePeriodSeconds: 2
  containers:
    - name: agent
      image: busybox:1.36-doesnotexist
      command: [sleep, infinity]
YAML
