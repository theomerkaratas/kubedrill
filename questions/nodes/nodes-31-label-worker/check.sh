source /questions/_shared/exam.sh
run "The label is set" '[ "$(kubectl get node cka-worker -o jsonpath="{.metadata.labels.kubedrill\.io/disk-31}")" = nvme ]'
