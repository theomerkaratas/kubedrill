source /questions/_shared/exam.sh
eq "Request" jx-strict deployment/feed '{.spec.template.spec.containers[0].resources.requests.cpu}' 50m
up "feed is running" jx-strict deployment/feed
