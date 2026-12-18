source /questions/_shared/exam.sh
eq "Claim asks for 200Mi" ckad-persistent-volume-claim pvc/data '{.spec.resources.requests.storage}' 200Mi
eq "Access mode is ReadWriteOnce" ckad-persistent-volume-claim pvc/data '{.spec.accessModes[0]}' ReadWriteOnce
soon "The claim is bound" '[ "$(kubectl -n ckad-persistent-volume-claim get pvc data -o jsonpath="{.status.phase}")" = Bound ]'
gone "The writer Pod is deleted" ckad-persistent-volume-claim pod/writer
eq "reader mounts the claim" ckad-persistent-volume-claim pod/reader '{.spec.volumes[0].persistentVolumeClaim.claimName}' data
soon "reader prints the saved text" 'kubectl -n ckad-persistent-volume-claim logs reader | grep -q persisted'
