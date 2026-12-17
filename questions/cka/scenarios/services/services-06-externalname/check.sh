source /questions/_shared/learn.sh
check "Service db is of type ExternalName" is sv06 service/db '{.spec.type}' ExternalName
check "It points at db.prod.example.com" is sv06 service/db '{.spec.externalName}' db.prod.example.com
