source /questions/_shared/learn.sh
check "Size is 2Gi" is drvoe18 pvc/archive '{.spec.resources.requests.storage}' '2Gi'
check "Mode is ReadOnlyMany" is drvoe18 pvc/archive '{.spec.accessModes[0]}' 'ReadOnlyMany'
