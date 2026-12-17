source /questions/_shared/learn.sh
check "restartPolicy is Never" is pd10 pod/app '{.spec.restartPolicy}' 'Never'
check "The Pod has Failed" is pd10 pod/app '{.status.phase}' 'Failed'
