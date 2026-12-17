source /questions/_shared/learn.sh
check "dark_mode is true" is cf15 configmap/flags '{.data.dark_mode}' 'true'
check "beta is untouched" is cf15 configmap/flags '{.data.beta}' 'false'
