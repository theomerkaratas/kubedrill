source /questions/_shared/exam.sh
eq "Short name" default crd/certificaterules.c39.kubedrill.io '{.spec.names.shortNames[0]}' crl39
