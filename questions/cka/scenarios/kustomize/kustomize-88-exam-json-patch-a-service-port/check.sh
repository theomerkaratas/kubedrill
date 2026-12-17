source /questions/_shared/exam.sh
eq "Port is 8080" kx-port service/web '{.spec.ports[0].port}' 8080
eq "Target port is 80" kx-port service/web '{.spec.ports[0].targetPort}' 80
