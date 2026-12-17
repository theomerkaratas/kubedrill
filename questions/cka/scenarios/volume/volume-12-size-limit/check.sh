source /questions/_shared/learn.sh
check "The limit is 64Mi" is vo12 pod/app '{.spec.volumes[?(@.name=="data")].emptyDir.sizeLimit}' '64Mi'
