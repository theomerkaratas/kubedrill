source /questions/_shared/volumes.sh
check "StorageClass local-retain uses provisioner rancher.io/local-path" is default storageclass/local-retain '{.provisioner}' rancher.io/local-path
check "StorageClass local-retain has reclaim policy Retain" is default storageclass/local-retain '{.reclaimPolicy}' Retain
check "StorageClass local-retain binds on first consumer" is default storageclass/local-retain '{.volumeBindingMode}' WaitForFirstConsumer
check "PVC reports-data uses StorageClass local-retain" is vol-reports pvc/reports-data '{.spec.storageClassName}' local-retain
check "Pod reports is running" ready vol-reports reports
check "PVC reports-data is Bound" bound vol-reports reports-data
