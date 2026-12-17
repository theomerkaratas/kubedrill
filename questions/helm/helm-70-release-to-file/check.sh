source /questions/_shared/learn.sh
check "chart-version.txt is right" file_is /course/hz70/chart-version.txt 0.3.2
check "revision.txt is right" file_is /course/hz70/revision.txt 3
