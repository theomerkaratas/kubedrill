source /questions/_shared/exam.sh
on "$CONTROLPLANE" 'rm -f /etc/sysctl.d/90-kubedrill.conf'
