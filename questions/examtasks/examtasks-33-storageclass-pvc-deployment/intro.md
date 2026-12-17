With `volumeBindingMode: WaitForFirstConsumer` a claim stays **Pending on purpose** until a Pod that uses it is scheduled. Don't debug it: create the Pod and it binds.
