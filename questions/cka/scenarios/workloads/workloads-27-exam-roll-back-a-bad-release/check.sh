source /questions/_shared/exam.sh
up "cart is fully rolled out" wx-cart deployment/cart
run "image file is correct" '[ "$(cat /course/workloads-27/image)" = nginx:1.27-alpine ]'
