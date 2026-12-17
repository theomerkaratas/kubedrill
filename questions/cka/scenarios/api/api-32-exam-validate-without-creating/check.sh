source /questions/_shared/exam.sh
run "The invalid file is named" '[ "$(tr -d "[:space:]" < /course/api-32/invalid)" = b.yaml ]'
gone "Nothing was created from a.yaml" px-dry pod/cand-a
