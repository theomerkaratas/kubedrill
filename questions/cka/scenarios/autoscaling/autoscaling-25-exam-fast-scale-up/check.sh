source /questions/_shared/exam.sh
eq "No window" ux-flash hpa/tickets '{.spec.behavior.scaleUp.stabilizationWindowSeconds}' 0
eq "Percent policy" ux-flash hpa/tickets '{.spec.behavior.scaleUp.policies[0].type}' Percent
eq "Every 15s" ux-flash hpa/tickets '{.spec.behavior.scaleUp.policies[0].periodSeconds}' 15
