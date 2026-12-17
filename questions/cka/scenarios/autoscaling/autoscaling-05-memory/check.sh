source /questions/_shared/learn.sh
check "The metric is memory" is au05 horizontalpodautoscaler/web '{.spec.metrics[0].resource.name}' 'memory'
check "Target is 70%" is au05 horizontalpodautoscaler/web '{.spec.metrics[0].resource.target.averageUtilization}' '70'
check "Max is 5" is au05 horizontalpodautoscaler/web '{.spec.maxReplicas}' '5'
