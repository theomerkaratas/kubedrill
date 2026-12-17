source /questions/_shared/learn.sh
fresh_ns ad10
fresh_dir /course/ad10
put /course/ad10/pod.yaml <<'FILE'
apiVersion: v1
kind: Pod
metadata:
  name: from-sam
  namespace: ad10
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
FILE
