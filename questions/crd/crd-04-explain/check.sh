source /questions/_shared/learn.sh
found() { on "$CONTROLPLANE" 'grep -q "Name of the database to back up" /course/cr04/explain.txt'; }
check "explain.txt contains the field description" found
