source /questions/_shared/exam.sh
soon "Exactly the other three remain" '[ "$(kubectl -n examtasks-43 get pods --no-headers -o custom-columns=N:.metadata.name | sort | xargs)" = "five three two" ]'
