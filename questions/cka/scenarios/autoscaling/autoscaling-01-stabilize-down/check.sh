source /questions/_shared/learn.sh
check "Scale-down window is 180s" is au01 horizontalpodautoscaler/web '{.spec.behavior.scaleDown.stabilizationWindowSeconds}' '180'
