source /questions/_shared/learn.sh
check "Size is 5Gi" is drvoe17 pvc/media '{.spec.resources.requests.storage}' '5Gi'
check "Mode is ReadWriteMany" is drvoe17 pvc/media '{.spec.accessModes[0]}' 'ReadWriteMany'
