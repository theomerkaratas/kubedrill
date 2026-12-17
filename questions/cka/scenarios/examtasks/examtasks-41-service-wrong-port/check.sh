source /questions/_shared/exam.sh
eq "Port is still 8080" examtasks-41 svc/web '{.spec.ports[0].port}' 8080
eq "targetPort is 80" examtasks-41 svc/web '{.spec.ports[0].targetPort}' 80
up "web is ready" examtasks-41 deploy/web
