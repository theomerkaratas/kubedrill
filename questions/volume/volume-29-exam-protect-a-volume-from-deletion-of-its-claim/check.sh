source /questions/_shared/exam.sh
run "The PV has policy Retain" '[ "$(kubectl get pv $(kubectl -n vx-orders get pvc orders-data -o jsonpath={.spec.volumeName}) -o jsonpath={.spec.persistentVolumeReclaimPolicy})" = Retain ]'
