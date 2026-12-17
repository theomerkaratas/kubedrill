source /questions/_shared/learn.sh
check "THEME is dark" is drcog18 configmap/ui-env '{.data.THEME}' 'dark'
