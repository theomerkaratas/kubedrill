source /questions/_shared/exam.sh
soon "The test Pods without keep are gone" '[ -z "$(kubectl -n ox-clean get pods -l "env=test,!keep" -o name)" ]'
eq "The kept test Pod survives" ox-clean pod/t3 '{.metadata.name}' t3
eq "The prod Pod survives" ox-clean pod/p1 '{.metadata.name}' p1
