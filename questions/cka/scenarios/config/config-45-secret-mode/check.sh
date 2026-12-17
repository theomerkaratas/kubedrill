source /questions/_shared/exam.sh
soon "The file has mode 400" '[ "$(kubectl -n config-45 exec vault -- stat -L -c %a /keys/id)" = 400 ]'
