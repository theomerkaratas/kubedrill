source /questions/_shared/exam.sh
eq "In memory" vx-fastio pod/sorter '{.spec.volumes[0].emptyDir.medium}' Memory
eq "Limited to 64Mi" vx-fastio pod/sorter '{.spec.volumes[0].emptyDir.sizeLimit}' 64Mi
soon "/scratch is a tmpfs" 'kubectl -n vx-fastio exec sorter -- df /scratch | grep -q tmpfs'
