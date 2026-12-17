"Roll back to revision 1" sounds like going back in time. It isn't.

Helm takes the content of revision 1 and **applies it as a new revision**:

```text
before    1: message=blue    superseded
          2: message=red     deployed

helm rollback paint 1

after     1: message=blue    superseded
          2: message=red     superseded
          3: message=blue    deployed     ◀── new, a copy of 1
```

History is only ever added to. So you can also undo a rollback: roll back to 2.
