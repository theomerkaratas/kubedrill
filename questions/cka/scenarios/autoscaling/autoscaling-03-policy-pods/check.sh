source /questions/_shared/learn.sh
check "Policy type is Pods" is au03 horizontalpodautoscaler/web '{.spec.behavior.scaleDown.policies[0].type}' 'Pods'
check "One Pod" is au03 horizontalpodautoscaler/web '{.spec.behavior.scaleDown.policies[0].value}' '1'
check "Per 60 seconds" is au03 horizontalpodautoscaler/web '{.spec.behavior.scaleDown.policies[0].periodSeconds}' '60'
