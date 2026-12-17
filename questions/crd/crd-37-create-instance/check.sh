source /questions/_shared/exam.sh
eq "The Ticket exists" crd-37 tickets.c37.kubedrill.io/disk-full '{.spec.severity}' high
