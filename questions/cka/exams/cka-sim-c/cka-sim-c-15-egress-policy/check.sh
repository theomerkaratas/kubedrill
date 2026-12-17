source /questions/_shared/netpol.sh
check "NetworkPolicy np-api exists" exists project-mamba np-api
check "api reaches mongo on 27017" allowed project-mamba/api project-mamba/mongo 27017
check "api reaches queue on 5672" allowed project-mamba/api project-mamba/queue 5672
check "api cannot reach mongo on 9000" blocked project-mamba/api project-mamba/mongo 9000
check "api cannot reach admin on 9000" blocked project-mamba/api project-mamba/admin 9000
