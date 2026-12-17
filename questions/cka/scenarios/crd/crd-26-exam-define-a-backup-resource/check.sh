source /questions/_shared/exam.sh
eq "Kind" default crd/backups.lab.kubedrill.io '{.spec.names.kind}' Backup
eq "Namespaced" default crd/backups.lab.kubedrill.io '{.spec.scope}' Namespaced
eq "Field target" default crd/backups.lab.kubedrill.io '{.spec.versions[0].schema.openAPIV3Schema.properties.spec.properties.target.type}' string
