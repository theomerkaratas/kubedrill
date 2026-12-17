source /questions/_shared/learn.sh
check "Size is 1Gi" is drvoe16 pvc/data '{.spec.resources.requests.storage}' '1Gi'
check "Mode is ReadWriteOnce" is drvoe16 pvc/data '{.spec.accessModes[0]}' 'ReadWriteOnce'
