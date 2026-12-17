source /questions/_shared/learn.sh
fresh_ns project-echo
fresh_dir /course/sim-c/4
pod() {  # name kind
  local res
  case $2 in
    none) res='{}' ;;
    burst) res='{requests: {cpu: 5m, memory: 8Mi}}' ;;
    full) res='{requests: {cpu: 5m, memory: 16Mi}, limits: {cpu: 5m, memory: 16Mi}}' ;;
  esac
  kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: $1, namespace: project-echo}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: main
      image: busybox:1.36
      command: [sleep, 1d]
      resources: $res
EOF
}
for p in billing:full chat:none feed:burst geo:none notify:burst; do pod "${p%:*}" "${p#*:}"; done
