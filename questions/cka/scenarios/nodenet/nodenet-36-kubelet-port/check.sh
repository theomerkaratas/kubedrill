source /questions/_shared/exam.sh
run "It is 10250" '[ "$(xargs < /course/nodenet/36/port.txt)" = 10250 ]'
