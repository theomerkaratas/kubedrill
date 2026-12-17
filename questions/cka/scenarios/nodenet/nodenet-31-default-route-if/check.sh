source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/31/if.txt)" = "$(ip route show default | awk "{for(i=1;i<NF;i++) if(\$i==\"dev\"){print \$(i+1); exit}}")" ]'
