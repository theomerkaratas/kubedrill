source /questions/_shared/exam.sh
eq "Type" services-40 svc/db '{.spec.type}' ExternalName
eq "Target" services-40 svc/db '{.spec.externalName}' db.prod.kubedrill.example
