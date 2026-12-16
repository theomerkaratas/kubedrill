source /questions/_shared/learn.sh
ok() { on "$CONTROLPLANE" 'grep -Eq "postgres-0" /course/api04/db.json' && on "$CONTROLPLANE" '! grep -q frontend-0 /course/api04/db.json'; }
check "db.json contains only the db Pod" ok
