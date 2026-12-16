source /questions/_shared/learn.sh
check "ConfigMap greeting has message hello" is api05 configmap/greeting '{.data.message}' hello
