source /questions/_shared/exam.sh
H=hpa/quote-hpa
B='{.spec.behavior.scaleDown'
eq "Minimum 3" l-quote $H '{.spec.minReplicas}' 3
eq "Maximum 18" l-quote $H '{.spec.maxReplicas}' 18
eq "CPU target is 60%" l-quote $H '{.spec.metrics[0].resource.target.averageUtilization}' 60
eq "Pods policy: 4" l-quote $H "$B.policies[?(/course/sim-l/14.type==\"Pods\")].value}" 4
eq "Percent policy: 25" l-quote $H "$B.policies[?(/course/sim-l/14.type==\"Percent\")].value}" 25
eq "Both within 60s" l-quote $H "$B.policies[*].periodSeconds}" '60 60'
eq "The policy which removes fewer Pods wins" l-quote $H "$B.selectPolicy}" Min
