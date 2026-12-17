source /questions/_shared/learn.sh
has() { local f=$1 text; shift; text=$(on "$CONTROLPLANE" "cat '/course/sim-b/7/$f'") || return 1; local re; for re in "$@"; do grep -Eq -- "$re" <<<"$text" || return 1; done; }
check "node.sh shows node usage, sorted by CPU" has node.sh 'top +(nodes?|no)( |$)' '--sort-by[= ]cpu'
check "pod.sh shows Pod usage in all Namespaces, sorted by memory" has pod.sh 'top +(pods?|po)( |$)' '--sort-by[= ]memory' '(-A|--all-namespaces)'
