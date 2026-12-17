source /questions/_shared/exam.sh
eq "The Service selects green" hardtasks-29 svc/site '{.spec.selector.app}' site-green
eq "Blue is scaled to 0" hardtasks-29 deploy/site-blue '{.spec.replicas}' 0
eq "Green has 2 replicas" hardtasks-29 deploy/site-green '{.spec.replicas}' 2
up "Green is ready" hardtasks-29 deploy/site-green
