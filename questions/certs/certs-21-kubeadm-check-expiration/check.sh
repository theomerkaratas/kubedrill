source /questions/_shared/learn.sh
t17() { on "$CONTROLPLANE" 'cd /course/ct21; grep -Eq "^apiserver " report.txt'; }
check "The report lists the apiserver certificate" t17
t18() { on "$CONTROLPLANE" 'cd /course/ct21; grep -Eq "^admin.conf " report.txt'; }
check "It lists admin.conf" t18
t19() { on "$CONTROLPLANE" 'cd /course/ct21; grep -q "CERTIFICATE AUTHORITY" report.txt'; }
check "It lists the CAs" t19
