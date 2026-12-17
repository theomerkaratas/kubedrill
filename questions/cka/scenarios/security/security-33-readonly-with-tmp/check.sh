source /questions/_shared/exam.sh
soon "/tmp is writable and / is not" 'kubectl -n security-33 exec sealed -- touch /tmp/ok && ! kubectl -n security-33 exec sealed -- touch /nope'
