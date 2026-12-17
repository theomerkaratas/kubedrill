source /questions/_shared/learn.sh
fresh_ns project-nova
fresh_dir /course/sim-b/4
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
metadata: {name: $1, namespace: project-nova}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: main
      image: busybox:1.36
      command: [sleep, 1d]
      resources: $res
EOF
}
for p in auth:full cart:burst exporter:none payments:full proxy:burst; do pod "${p%:*}" "${p#*:}"; done
