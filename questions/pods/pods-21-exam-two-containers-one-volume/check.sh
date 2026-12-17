source /questions/_shared/exam.sh
soon "reader prints what writer produces" 'kubectl -n ox-pair logs clock -c reader | grep -q 20'
