source /questions/_shared/exam.sh
soon "b sees what a writes" 'kubectl -n volume-36 exec pair -c a -- touch /out/hello && kubectl -n volume-36 exec pair -c b -- ls /in/hello'
