source /questions/_shared/learn.sh
check "The quota allows 2 Pods" is sc08 resourcequota/team '{.spec.hard.pods}' 2
check "The quota allows 3 ConfigMaps" is sc08 resourcequota/team '{.spec.hard.configmaps}' 3
two() { [ "$(kubectl -n sc08 get pods -o name | wc -l)" -eq 2 ]; }
check "Exactly 2 Pods exist" two
