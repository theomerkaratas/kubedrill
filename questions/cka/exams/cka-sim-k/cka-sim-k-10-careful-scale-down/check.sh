source /questions/_shared/exam.sh
H=hpa/booking-hpa
eq "It targets booking-app" k-booking $H '{.spec.scaleTargetRef.name}' booking-app
eq "Minimum 1" k-booking $H '{.spec.minReplicas}' 1
eq "Maximum 4" k-booking $H '{.spec.maxReplicas}' 4
eq "CPU target is 55%" k-booking $H '{.spec.metrics[0].resource.target.averageUtilization}' 55
eq "Scale-down window is 240s" k-booking $H '{.spec.behavior.scaleDown.stabilizationWindowSeconds}' 240
