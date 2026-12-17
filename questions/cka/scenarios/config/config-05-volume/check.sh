source /questions/_shared/learn.sh
file() { [ "$(kubectl -n cf05 exec app -- cat "/etc/settings/$1")" = "$2" ]; }
check "/etc/settings/COLOR contains blue" file COLOR blue
check "/etc/settings/MODE contains dark" file MODE dark
