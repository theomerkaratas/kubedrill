source /questions/_shared/learn.sh
check "Scale-down is disabled" is au04 horizontalpodautoscaler/web '{.spec.behavior.scaleDown.selectPolicy}' 'Disabled'
