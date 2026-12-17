source /questions/_shared/learn.sh
check "THEME_COLOR is blue" [ "$(kubectl -n cf04 exec app -- printenv THEME_COLOR)" = blue ]
no_mode() { kubectl -n cf04 get pod app && ! kubectl -n cf04 exec app -- printenv MODE; }
check "MODE was not injected" no_mode
