source /questions/_shared/exam.sh
H=hpa/checkout-web
eq "It targets checkout-web" h-checkout $H '{.spec.scaleTargetRef.name}' checkout-web
eq "Minimum 3" h-checkout $H '{.spec.minReplicas}' 3
eq "Maximum 9" h-checkout $H '{.spec.maxReplicas}' 9
eq "CPU target is 65%" h-checkout $H '{.spec.metrics[0].resource.target.averageUtilization}' 65
