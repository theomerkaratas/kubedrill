source /questions/_shared/exam.sh
eq "Default backend" ingress-42 ingress/catchall '{.spec.defaultBackend.service.name}' fallback
eq "No rules" ingress-42 ingress/catchall '{.spec.rules}' ''
