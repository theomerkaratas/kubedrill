source /questions/_shared/learn.sh
check "The default backend is Service fallback" is ig04 ingress/catchall '{.spec.defaultBackend.service.name}' fallback
check "On port 80" is ig04 ingress/catchall '{.spec.defaultBackend.service.port.number}' 80
