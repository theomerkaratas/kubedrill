source /questions/_shared/exam.sh
run "apps/v1 and batch/v1 are listed" 'grep -qx apps/v1 /course/api/42/versions.txt && grep -qx batch/v1 /course/api/42/versions.txt'
