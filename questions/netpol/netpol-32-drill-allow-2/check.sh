source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "app can reach db" allowed drnel32/app drnel32/db 5432
check "debug cannot reach db" blocked drnel32/debug drnel32/db 5432
