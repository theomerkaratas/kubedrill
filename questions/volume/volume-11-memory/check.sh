source /questions/_shared/learn.sh
check "The emptyDir is in memory" is vo11 pod/app '{.spec.volumes[?(@.name=="data")].emptyDir.medium}' 'Memory'
