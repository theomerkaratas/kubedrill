source /questions/_shared/exam.sh
H=hpa/payments-hpa
eq "It targets payments-worker" g-backend $H '{.spec.scaleTargetRef.name}' payments-worker
eq "Minimum 2" g-backend $H '{.spec.minReplicas}' 2
eq "Maximum 10" g-backend $H '{.spec.maxReplicas}' 10
eq "It scales on memory" g-backend $H '{.spec.metrics[0].resource.name}' memory
eq "At 70% utilisation" g-backend $H '{.spec.metrics[0].resource.target.averageUtilization}' 70
