source /questions/_shared/exam.sh
eq "Column name" default crd/tunnels.lab.kubedrill.io '{.spec.versions[0].additionalPrinterColumns[0].name}' Region
eq "Column path" default crd/tunnels.lab.kubedrill.io '{.spec.versions[0].additionalPrinterColumns[0].jsonPath}' .spec.region
