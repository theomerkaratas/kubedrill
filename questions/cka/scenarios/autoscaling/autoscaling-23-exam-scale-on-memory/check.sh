source /questions/_shared/exam.sh
eq "Memory" ux-cache hpa/sessions '{.spec.metrics[0].resource.name}' memory
eq "200Mi" ux-cache hpa/sessions '{.spec.metrics[0].resource.target.averageValue}' 200Mi
eq "max" ux-cache hpa/sessions '{.spec.maxReplicas}' 4
