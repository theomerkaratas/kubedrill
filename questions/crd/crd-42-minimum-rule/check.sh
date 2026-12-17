source /questions/_shared/exam.sh
eq "minimum is 1" default crd/pools.c42.kubedrill.io '{.spec.versions[0].schema.openAPIV3Schema.properties.spec.properties.size.minimum}' 1
