A bootstrap token looks like this:

```text
   abcdef . 0123456789abcdef
   └─id─┘   └────secret────┘
   public    the password
     │
     └──▶ stored as  Secret  bootstrap-token-abcdef  in kube-system
```

There is nothing special behind it. `kubeadm token create` makes a normal **Secret**. `kubeadm token list` reads those Secrets. `kubeadm token delete` deletes one.

It has a TTL, 24 hours by default, because it is a password that lets machines into your cluster.
