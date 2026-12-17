source /questions/_shared/exam.sh
run "The report is right" '[ "$(awk "{print \$1, \$2}" /course/api-34/report)" = "$(printf "NAME IMAGE\nalpha httpd:2-alpine\nzulu nginx:1.27-alpine")" ]'
