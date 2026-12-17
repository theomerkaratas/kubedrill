source /questions/_shared/volumes.sh
empty() { kubectl -n vol-logs get pod logger -o jsonpath='{.spec.volumes[?(@.name=="logs")].emptyDir}' | grep -q '{'; }
shared() { kubectl -n vol-logs exec logger -c writer -- sh -c 'echo probe > /var/log/app/.probe' && [ "$(kubectl -n vol-logs exec logger -c reader -- cat /data/.probe)" = probe ]; }
check "Pod logger is running" ready vol-logs logger
check "Volume logs is an emptyDir" empty
check "What writer puts in /var/log/app is visible to reader in /data" shared
