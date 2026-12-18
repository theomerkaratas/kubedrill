source /questions/_shared/exam.sh
source /questions/_shared/netpol.sh
check "NetworkPolicy db-allow-api exists" exists ckad-netpol-ingress db-allow-api
check "api can reach db on 5432" allowed ckad-netpol-ingress/api ckad-netpol-ingress/db 5432
check "other cannot reach db on 5432" blocked ckad-netpol-ingress/other ckad-netpol-ingress/db 5432
check "other can still reach api" allowed ckad-netpol-ingress/other ckad-netpol-ingress/api 8080
