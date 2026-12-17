source /questions/_shared/exam.sh
run "The unusual permission is in the report" 'grep -E "endpoints.*deletecollection" /course/rbac/41/perms.txt'
