source /questions/_shared/exam.sh
H=hpa/storefront
eq "It targets Deployment storefront" d-web $H '{.spec.scaleTargetRef.name}' storefront
eq "Minimum 2" d-web $H '{.spec.minReplicas}' 2
eq "Maximum 8" d-web $H '{.spec.maxReplicas}' 8
eq "60% CPU" d-web $H '{.spec.metrics[0].resource.target.averageUtilization}' 60
eq "Scale-down window is 30s" d-web $H '{.spec.behavior.scaleDown.stabilizationWindowSeconds}' 30
