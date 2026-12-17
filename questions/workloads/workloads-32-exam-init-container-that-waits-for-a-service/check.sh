source /questions/_shared/exam.sh
like "The init container waits for inventory" wx-shop deployment/shop '{.spec.template.spec.initContainers[?(@.name=="wait-inventory")].command}' 'inventory'
eq "Service inventory exists" wx-shop service/inventory '{.spec.ports[0].port}' 80
up "shop is ready" wx-shop deployment/shop
