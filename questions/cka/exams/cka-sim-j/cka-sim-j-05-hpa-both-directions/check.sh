source /questions/_shared/exam.sh
H=hpa/portal-hpa
eq "It targets portal-ui" j-portal $H '{.spec.scaleTargetRef.name}' portal-ui
eq "Minimum 3" j-portal $H '{.spec.minReplicas}' 3
eq "Maximum 14" j-portal $H '{.spec.maxReplicas}' 14
eq "CPU target is 70%" j-portal $H '{.spec.metrics[0].resource.target.averageUtilization}' 70
like "Scale up: 25%" j-portal $H '{.spec.behavior.scaleUp.policies[?(/course/sim-j/5.type=="Percent")].value}' '(^| )25( |$)'
like "Scale up: every 30s" j-portal $H '{.spec.behavior.scaleUp.policies[?(/course/sim-j/5.value==25)].periodSeconds}' '^30$'
eq "Scale down: 15%" j-portal $H '{.spec.behavior.scaleDown.policies[0].value}' 15
eq "Scale down: every 90s" j-portal $H '{.spec.behavior.scaleDown.policies[0].periodSeconds}' 90
