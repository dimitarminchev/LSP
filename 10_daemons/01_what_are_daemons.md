## What are Daemons?

A **daemon** is a process that runs in the background without being attached to a controlling terminal.

Typically, **daemons** are started at system boot, run as **root** or another special user (_for example **apache** or **postfix**_) and perform system-level tasks.

Traditionally, the name of a daemon often ends with **d** (_for example **crond** and **sshd**_), but this is a convention rather than a requirement.

A daemon has two general requirements:
- it must run as a child of **init** (_or its replacement in the system, for example **systemd**_);
- it must not be attached to a terminal.
