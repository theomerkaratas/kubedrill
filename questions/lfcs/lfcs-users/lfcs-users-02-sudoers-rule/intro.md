Never edit `/etc/sudoers` by hand. Put rules in a file in `/etc/sudoers.d/` and check the syntax with `visudo -cf <file>`. A syntax error there locks everyone out of sudo.
