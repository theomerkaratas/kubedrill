source /questions/_shared/volumes.sh
reads() { [ "$(kubectl -n vol-wiki exec wiki -- cat /data/pages.txt)" = "wiki pages" ]; }
check "PVC wiki-data is Bound" bound vol-wiki wiki-data
check "PVC wiki-data is bound to the existing wiki-pv" is vol-wiki pvc/wiki-data '{.spec.volumeName}' wiki-pv
check "Pod wiki is running" ready vol-wiki wiki
check "Pod wiki can read the old data in /data/pages.txt" reads
