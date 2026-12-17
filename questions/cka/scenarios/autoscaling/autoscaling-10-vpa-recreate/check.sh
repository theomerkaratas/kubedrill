source /questions/_shared/learn.sh
check "Mode is Recreate" is au10 verticalpodautoscalers.autoscaling.k8s.io/web '{.spec.updatePolicy.updateMode}' 'Recreate'
