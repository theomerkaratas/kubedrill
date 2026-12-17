source /questions/_shared/learn.sh
check "The ConfigMap is immutable" is cf10 configmap/settings '{.immutable}' true
check "COLOR is still blue" is cf10 configmap/settings '{.data.COLOR}' blue
