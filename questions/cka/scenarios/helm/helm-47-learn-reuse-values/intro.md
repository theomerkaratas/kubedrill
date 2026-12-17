This one causes real outages.

Someone installed with `--set replicas=3`. Months later you only want to change the message:

```text
helm upgrade shop ./chart --set message=sale
```

As soon as you pass **any** value, Helm builds the new release from the chart defaults plus *only what you passed now*. `replicas=3` is not in your command, so you are back at **1 replica**.

```text
helm upgrade ... --set message=sale                  replicas: 1   ✗
helm upgrade ... --reuse-values --set message=sale   replicas: 3   ✓
```

Before upgrading a release you didn't install: `helm get values <release>`.
