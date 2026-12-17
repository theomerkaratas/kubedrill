source /questions/_shared/exam.sh
run "The right three policies are listed" '[ "$(grep -v "^ *$" /course/netpol-50/policies | tr -d " ")" = "$(printf "all-pods\npay-egress\nweb-tier")" ]'
