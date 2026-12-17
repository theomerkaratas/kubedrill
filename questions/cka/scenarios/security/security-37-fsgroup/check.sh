source /questions/_shared/exam.sh
soon "/data belongs to group 4242" '[ "$(kubectl -n security-37 exec owner -- stat -c %g /data)" = 4242 ]'
