source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np20
fresh_dir /course/np20
pod np20 api "app: api" 80
pod np20 staff "role: staff" 80
pod np20 bot "role: bot" 80
pod np20 visitor "role: guest" 80
wait_pods np20
