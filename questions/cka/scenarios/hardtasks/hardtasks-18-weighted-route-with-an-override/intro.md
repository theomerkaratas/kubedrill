One HTTPRoute can hold several rules. A rule that also matches a header is more specific than one that only matches the path, and `weight` on the backends splits what is left.
