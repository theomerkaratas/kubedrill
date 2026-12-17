source /questions/_shared/exam.sh
run "The description is saved" 'grep -q "How long to wait between two checks, as a Go duration" /course/crd/40/desc.txt'
