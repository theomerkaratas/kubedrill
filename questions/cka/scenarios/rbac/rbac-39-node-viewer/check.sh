source /questions/_shared/exam.sh
run "It can list Nodes" 'kubectl auth can-i list nodes --as=capacity-bot'
run "It cannot delete them" '! kubectl auth can-i delete nodes --as=capacity-bot'
