source /questions/_shared/exam.sh
run "backup has weight -5" 'helm template web /course/sc104/hooks/2/hello -s templates/backup.yaml | grep -Eq "hook-weight.?: *.-5."'
run "notify has weight 5" 'helm template web /course/sc104/hooks/2/hello -s templates/notify.yaml | grep -Eq "hook-weight.?: *.5."'
run "backup is deleted on success" 'helm template web /course/sc104/hooks/2/hello -s templates/backup.yaml | grep "hook-delete-policy" | grep -q hook-succeeded'
run "notify is deleted on success" 'helm template web /course/sc104/hooks/2/hello -s templates/notify.yaml | grep "hook-delete-policy" | grep -q hook-succeeded'
