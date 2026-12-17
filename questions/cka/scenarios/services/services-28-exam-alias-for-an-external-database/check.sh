source /questions/_shared/exam.sh
eq "Type ExternalName" dx-crm service/crm-db '{.spec.type}' ExternalName
eq "Points at the host" dx-crm service/crm-db '{.spec.externalName}' pg.example.internal
