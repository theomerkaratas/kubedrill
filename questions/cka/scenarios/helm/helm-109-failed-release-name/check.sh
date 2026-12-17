source /questions/_shared/exam.sh
run "All three names" '[ "$(sort /course/helm/109/releases.txt | xargs)" = "alpha bravo kilo" ]'
