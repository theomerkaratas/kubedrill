source /questions/_shared/exam.sh
eq "Kind" default crd/backups.c36.kubedrill.io '{.spec.names.kind}' Backup
eq "Namespaced" default crd/backups.c36.kubedrill.io '{.spec.scope}' Namespaced
eq "spec.target is a string" default crd/backups.c36.kubedrill.io '{.spec.versions[0].schema.openAPIV3Schema.properties.spec.properties.target.type}' string
