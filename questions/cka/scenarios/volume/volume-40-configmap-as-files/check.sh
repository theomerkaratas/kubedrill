source /questions/_shared/exam.sh
soon "Only index.html is there" '[ "$(kubectl -n volume-40 exec web -- ls /usr/share/nginx/html)" = index.html ] && [ "$(kubectl -n volume-40 exec web -- cat /usr/share/nginx/html/index.html)" = drill-page ]'
