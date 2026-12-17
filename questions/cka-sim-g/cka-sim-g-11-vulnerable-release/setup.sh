source /questions/_shared/exam.sh
for r in "meadow-page g-team-a" "harbor-page g-team-b" "canyon-page g-team-c"; do
  set -- $r
  helm uninstall "$1" -n "$2" 2>/dev/null || true
  fresh_ns "$2"
done
fresh_dir /course/sim-g/11
learn_chart /course/sim-g/11/chart
helm install meadow-page /course/sim-g/11/chart -n g-team-a --set replicas=0,image.repository=localhost/kubedrill/banner,image.tag=v2
helm install harbor-page /course/sim-g/11/chart -n g-team-b --set replicas=0,image.repository=localhost/kubedrill/banner,image.tag=v1
helm install canyon-page /course/sim-g/11/chart -n g-team-c --set replicas=0,image.repository=localhost/kubedrill/banner,image.tag=v3
