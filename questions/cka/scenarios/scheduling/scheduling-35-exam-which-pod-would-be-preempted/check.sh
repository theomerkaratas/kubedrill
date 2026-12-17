source /questions/_shared/exam.sh
run "The right Pod is named" '[ "$(tr -d "[:space:]" < /course/scheduling-35/victim)" = thumbnails ]'
