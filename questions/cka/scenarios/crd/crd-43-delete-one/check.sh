source /questions/_shared/exam.sh
gone "obsolete is gone" crd-43 widgets.c43.kubedrill.io/obsolete
eq "current is still there" crd-43 widgets.c43.kubedrill.io/current '{.metadata.name}' current
