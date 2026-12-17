The public URL and the path the app knows are often different:

```text
client asks   /shop/cart
app receives  /cart

filters:
- type: URLRewrite
  urlRewrite:
    path:
      type: ReplacePrefixMatch
      replacePrefixMatch: /
```
