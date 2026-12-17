source /questions/_shared/exam.sh
eq "shipper is a native sidecar" wx-ledger deployment/ledger '{.spec.template.spec.initContainers[?(@.name=="shipper")].restartPolicy}' Always
soon "The sidecar shows the app's log" 'kubectl -n wx-ledger logs deploy/ledger -c shipper | grep -q entry'
