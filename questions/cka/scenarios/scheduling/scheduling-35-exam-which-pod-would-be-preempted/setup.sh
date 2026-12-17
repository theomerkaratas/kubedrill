source /questions/_shared/exam.sh
fresh_ns sx-prio
fresh_dir /course/scheduling-35
node_sh <<'KUBEDRILL_SETUP'
for p in "sx-low 100" "sx-mid 5000" "sx-high 90000"; do set -- $p; kubectl delete priorityclass $1 --ignore-not-found; kubectl create priorityclass $1 --value=$2; done
mk() { kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: $1, namespace: sx-prio}
spec:
  priorityClassName: $2
  containers: [{name: c, image: "nginx:1.27-alpine"}]
EOF
}
mk checkout sx-high
mk thumbnails sx-low
mk search sx-mid
KUBEDRILL_SETUP
