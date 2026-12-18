source /questions/_shared/exam.sh
run "frontend.txt lists the frontend Pods" '[ "$(sort /course/ckad/jsonpath-report/frontend.txt | tr -d "[:space:]")" = "fe-1fe-2fe-3" ]'
run "frontend.txt has one name per line" '[ "$(grep -c . /course/ckad/jsonpath-report/frontend.txt)" = 3 ]'
run "images.txt lists each image once, sorted" '[ "$(cat /course/ckad/jsonpath-report/images.txt)" = "$(printf "busybox:1.36\nnginx:1.26-alpine\nnginx:1.27-alpine")" ]'
