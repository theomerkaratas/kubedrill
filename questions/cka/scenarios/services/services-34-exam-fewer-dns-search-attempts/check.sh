source /questions/_shared/exam.sh
soon "resolv.conf has ndots:2" 'kubectl -n dx-crawl exec crawler -- grep -q "ndots:2" /etc/resolv.conf'
