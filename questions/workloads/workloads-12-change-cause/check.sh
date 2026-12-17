source /questions/_shared/learn.sh
check "The change cause is set" is wl12 deployment/web '{.metadata.annotations.kubernetes\.io/change-cause}' 'initial release'
