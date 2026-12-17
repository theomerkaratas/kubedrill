source /questions/_shared/learn.sh
check "The CRD exists and is Established" kubectl wait --for=condition=Established crd/backups.cr03.example.com --timeout=30s
check "It is namespaced" [ "$(kubectl get crd backups.cr03.example.com -o jsonpath='{.spec.scope}')" = Namespaced ]
check "spec.database is a string" [ "$(kubectl get crd backups.cr03.example.com -o jsonpath='{.spec.versions[0].schema.openAPIV3Schema.properties.spec.properties.database.type}')" = string ]
