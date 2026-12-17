source /questions/_shared/exam.sh
soon "/etc/hosts has the entry" 'kubectl -n ox-hosts exec tester -- grep -Eq "192.0.2.77[[:space:]]+vault.lab.internal" /etc/hosts'
