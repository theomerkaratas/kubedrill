source /questions/_shared/learn.sh
check "backoffLimit is 2" is wl13 job/report '{.spec.backoffLimit}' '2'
check "The deadline is 120s" is wl13 job/report '{.spec.activeDeadlineSeconds}' '120'
