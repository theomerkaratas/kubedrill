source /questions/_shared/learn.sh
check "The CRD has a Database column for .spec.database" [ "$(kubectl get crd backups.cr08.example.com -o jsonpath='{.spec.versions[0].additionalPrinterColumns[?(@.name=="Database")].jsonPath}')" = .spec.database ]
