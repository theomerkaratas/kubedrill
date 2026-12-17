source /questions/_shared/exam.sh
eq "Type is NodePort" services-37 svc/shop '{.spec.type}' NodePort
