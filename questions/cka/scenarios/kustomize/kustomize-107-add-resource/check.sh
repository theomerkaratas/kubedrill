source /questions/_shared/exam.sh
eq "Service web exists" kustomize-107 svc/web '{.spec.ports[0].port}' 80
