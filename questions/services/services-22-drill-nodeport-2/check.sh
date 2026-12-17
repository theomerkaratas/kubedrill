source /questions/_shared/learn.sh
check "nodePort is 31102" is drses22 service/blog '{.spec.ports[0].nodePort}' '31102'
