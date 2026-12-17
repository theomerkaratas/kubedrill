In a real cluster every team writes memory differently. To compare two values, bring them to the **same unit** first. Bytes always works.

```
value      multiply by               bytes
-------    ------------------------  -------------
300M       1,000,000                 300,000,000
300Mi      1,048,576                 314,572,800
0.3Gi      1,073,741,824             322,122,547
310000Ki   1,024                     317,440,000
```

Notice that the biggest *number* (`310000Ki`) is not the biggest *amount* (`0.3Gi` is).

A quick way in the exam, without exact arithmetic:

```
1Gi = 1024Mi = 1048576Ki
1Mi = 1024Ki
1M  ≈ 0.954Mi
```
