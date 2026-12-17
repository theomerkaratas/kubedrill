source /questions/_shared/exam.sh
fresh_ns j-mailer
fresh_dir /course/sim-j/15
put /course/sim-j/15/mailer.conf <<'TXT'
host=smtp.kubedrill.localhost
port=2525
retries=4
TXT
