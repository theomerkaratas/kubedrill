source /questions/_shared/learn.sh
env_is() { [ "$(kubectl -n cf03 exec app -- printenv "$1")" = "$2" ]; }
check "COLOR=blue inside the container" env_is COLOR blue
check "MODE=dark inside the container" env_is MODE dark
