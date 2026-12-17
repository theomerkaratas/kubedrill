source /questions/_shared/learn.sh
w() { file_is /course/sc15/node.txt "$(kubectl -n sc15 get pod mystery -o jsonpath='{.spec.nodeName}')"; }
check "node.txt has the node name" w
