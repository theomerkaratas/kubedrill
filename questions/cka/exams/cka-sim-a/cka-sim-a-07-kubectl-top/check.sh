source /questions/_shared/learn.sh
has() { local f=$1 text; shift; text=$(on "$CONTROLPLANE" "cat '/course/sim-a/7/$f'") || return 1; local re; for re in "$@"; do grep -Eq -- "$re" <<<"$text" || return 1; done; }
check "node.sh shows node usage" has node.sh 'top +(nodes?|no)( |$)' 
check "pod.sh shows Pod usage and their containers, in all Namespaces" has pod.sh 'top +(pods?|po)( |$)' '--containers' '(-A|--all-namespaces)'
