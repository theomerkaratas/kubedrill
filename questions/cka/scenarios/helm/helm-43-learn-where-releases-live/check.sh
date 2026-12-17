source /questions/_shared/learn.sh
check "count.txt has the number of revisions" file_is /course/h43/count.txt 4
check "current.txt names the Secret of the current revision" file_is /course/h43/current.txt sh.helm.release.v1.ledger.v4
