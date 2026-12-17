source /questions/_shared/learn.sh
check "nodePort is 31101" is drses21 service/shop '{.spec.ports[0].nodePort}' '31101'
