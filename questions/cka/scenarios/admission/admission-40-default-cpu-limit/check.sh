source /questions/_shared/exam.sh
run "It was team-defaults" '[ "$(xargs < /course/admission/40/source.txt)" = team-defaults ]'
