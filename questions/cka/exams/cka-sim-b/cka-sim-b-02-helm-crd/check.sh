source /questions/_shared/learn.sh
check "Release backup-operator is deployed in backup-system" deployed backup-system backup-operator
check "The CRD is installed" kubectl get crd backuppolicies.lab.kubedrill.io
value() { [ "$(kubectl get backuppolicies.lab.kubedrill.io nightly -o jsonpath='{.spec.retentionDays}')" = '30' ]; }
check "BackupPolicy nightly exists with retentionDays: 30" value
