source /questions/_shared/exam.sh
eq "Column name" default crd/apps.c41.kubedrill.io '{.spec.versions[0].additionalPrinterColumns[0].name}' Owner
eq "Column path" default crd/apps.c41.kubedrill.io '{.spec.versions[0].additionalPrinterColumns[0].jsonPath}' .spec.owner
