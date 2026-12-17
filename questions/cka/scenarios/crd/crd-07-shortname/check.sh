source /questions/_shared/learn.sh
check "The CRD has short name bkcr07" [ "$(kubectl get crd backups.cr07.example.com -o jsonpath='{.spec.names.shortNames[0]}')" = bkcr07 ]
