source /questions/_shared/learn.sh
check "Scale-up window is 60s" is au02 horizontalpodautoscaler/web '{.spec.behavior.scaleUp.stabilizationWindowSeconds}' '60'
