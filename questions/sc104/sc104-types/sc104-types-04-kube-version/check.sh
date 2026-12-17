source /questions/_shared/exam.sh
run "1.30 is refused" '! helm template web /course/sc104/types/4/hello --kube-version 1.30.4'
run "1.31 is accepted" 'helm template web /course/sc104/types/4/hello --kube-version 1.31.0'
run "A provider build of 1.31 is accepted" 'helm template web /course/sc104/types/4/hello --kube-version 1.31.2-gke.100'
