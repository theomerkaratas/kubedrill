source /questions/_shared/learn.sh
check "nodePort is 31105" is drses25 service/chat '{.spec.ports[0].nodePort}' '31105'
