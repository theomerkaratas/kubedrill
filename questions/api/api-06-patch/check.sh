source /questions/_shared/learn.sh
check "color is green" is api06 configmap/theme '{.data.color}' green
check "font is still mono" is api06 configmap/theme '{.data.font}' mono
