source /questions/_shared/exam.sh
soon "Both values are there" '[ "$(kubectl -n config-43 exec both -- printenv CITY) $(kubectl -n config-43 exec both -- printenv PIN)" = "ankara 4410" ]'
