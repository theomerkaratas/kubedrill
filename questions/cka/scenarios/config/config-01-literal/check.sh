source /questions/_shared/learn.sh
check "COLOR is blue" is cf01 configmap/settings '{.data.COLOR}' blue
check "MODE is dark" is cf01 configmap/settings '{.data.MODE}' dark
