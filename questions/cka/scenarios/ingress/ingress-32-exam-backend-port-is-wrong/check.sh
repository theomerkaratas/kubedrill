source /questions/_shared/exam.sh
eq "Backend port matches the Service" ix-docs ingress/docs '{.spec.rules[0].http.paths[0].backend.service.port.number}' 8088
eq "The Service is unchanged" ix-docs service/docs '{.spec.ports[0].port}' 8088
