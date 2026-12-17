source /questions/_shared/learn.sh
check "The message is blue again" is h44 configmap/paint-hello '{.data.message}' blue
check "revision.txt has the revision after the rollback" file_is /course/h44/revision.txt 3
