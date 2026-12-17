source /questions/_shared/exam.sh
eq "It uses claim data" volume-39 pod/reader '{.spec.volumes[?(@.name=="d")].persistentVolumeClaim.claimName}' data
soon "reader is running" '[ "$(kubectl -n volume-39 get pod reader -o jsonpath="{.status.phase}")" = Running ]'
