source /questions/_shared/learn.sh
check "It targets web" is au09 verticalpodautoscalers.autoscaling.k8s.io/web '{.spec.targetRef.name}' 'web'
check "Mode is Off" is au09 verticalpodautoscalers.autoscaling.k8s.io/web '{.spec.updatePolicy.updateMode}' 'Off'
