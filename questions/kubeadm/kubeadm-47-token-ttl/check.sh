source /questions/_shared/exam.sh
run "The token exists" 'kubectl -n kube-system get secret bootstrap-token-kd4711'
run "Its description is contractor" '[ "$(kubectl -n kube-system get secret bootstrap-token-kd4711 -o jsonpath="{.data.description}" | base64 -d)" = contractor ]'
run "It expires" 'kubectl -n kube-system get secret bootstrap-token-kd4711 -o jsonpath="{.data.expiration}" | grep -q .'
