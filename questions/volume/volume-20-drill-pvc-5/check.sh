source /questions/_shared/learn.sh
check "Size is 3Gi" is drvoe20 pvc/uploads '{.spec.resources.requests.storage}' '3Gi'
check "Mode is ReadWriteMany" is drvoe20 pvc/uploads '{.spec.accessModes[0]}' 'ReadWriteMany'
