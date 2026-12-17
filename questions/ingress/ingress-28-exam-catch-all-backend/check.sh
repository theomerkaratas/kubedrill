source /questions/_shared/exam.sh
eq "Default backend" ix-site ingress/site '{.spec.defaultBackend.service.name}' not-found
eq "Rule for www" ix-site ingress/site '{.spec.rules[0].host}' www.example.com
