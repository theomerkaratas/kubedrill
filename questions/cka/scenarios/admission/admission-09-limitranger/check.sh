source /questions/_shared/learn.sh
check "Pod app exists" kubectl -n ad09 get pod app
check "limit.txt has the injected limit" file_is /course/ad09/limit.txt '192Mi'
