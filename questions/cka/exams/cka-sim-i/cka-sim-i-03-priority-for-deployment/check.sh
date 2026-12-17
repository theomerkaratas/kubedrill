source /questions/_shared/exam.sh
eq "PriorityClass has value 750000" default priorityclass/i-checkout-critical '{.value}' 750000
eq "pay-web uses it" i-pay deploy/pay-web '{.spec.template.spec.priorityClassName}' i-checkout-critical
up "The rollout is complete" i-pay deploy/pay-web
