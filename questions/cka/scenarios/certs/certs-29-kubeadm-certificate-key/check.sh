source /questions/_shared/learn.sh
t41() { on "$CONTROLPLANE" 'cd /course/ct29; grep -Exq "[0-9a-f]{64}" key.txt'; }
check "key.txt has a 64 character hex key" t41
