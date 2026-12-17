source /questions/_shared/learn.sh
check "nodePort is 31103" is drses23 service/docs '{.spec.ports[0].nodePort}' '31103'
