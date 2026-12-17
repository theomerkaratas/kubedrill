source /questions/_shared/exam.sh
eq "Value is 77000" default priorityclass/examtasks-44-high '{.value}' 77000
eq "payments uses it" examtasks-44 deploy/payments '{.spec.template.spec.priorityClassName}' examtasks-44-high
up "payments is ready" examtasks-44 deploy/payments
