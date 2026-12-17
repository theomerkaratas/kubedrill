source /questions/_shared/learn.sh
check "ResourceQuota team-quota exists" is kz58 resourcequota/team-quota '{.spec.hard.pods}' '10'
