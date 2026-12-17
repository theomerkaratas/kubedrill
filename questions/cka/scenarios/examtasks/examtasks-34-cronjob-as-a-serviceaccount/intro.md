A CronJob nests three levels: the CronJob holds a `jobTemplate`, which holds a Pod `template`. `serviceAccountName` belongs in the innermost one.
