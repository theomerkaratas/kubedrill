source /questions/_shared/exam.sh
run "Secret web-api has the file content" '[ "$(kubectl -n kx-sec get secret web-api -o jsonpath="{.data.api\.key}" | base64 -d)" = lab-key-991 ]'
