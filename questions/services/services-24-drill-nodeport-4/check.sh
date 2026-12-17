source /questions/_shared/learn.sh
check "nodePort is 31104" is drses24 service/wiki '{.spec.ports[0].nodePort}' '31104'
