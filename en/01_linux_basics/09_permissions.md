## File Permissions

Traditional file systems support three **modes** for file usage: **read**, **write** and **execute**.

On the other hand, every file in Linux belongs to a **user** and a **group**, which by default are the creator of the file and their primary group. Based on this, three **levels** of access rights for file operations are defined: **owner**, **group** and **public**.

By combining the three levels and the three modes, 9 possible characteristics of files are obtained, which can be presented with the following bitmask (the first flag indicates whether the field describes a directory or a file):

![09_permissions_fig1.png](09_permissions_fig1.png)

In the above example, the file owner has full rights over the file, the members of the file's group have read and execute rights, and all other users have only read rights.

In the console mode of Linux, we can view the rights of the elements in the current directory using the command:

```
ls -la
```

![09_permissions_fig2.png](09_permissions_fig2.png)

In Linux, there are additional special modes defined for files and directories. One of these modes is **SUID** (_short for: Set User ID_), which is identified in the permissions mask with `(s)` instead of `(x)` at the owner level. When a file with executable code is in this mode and is executed, the created processes and resources will belong to the owner of the file, not to the user who started the application.

Another special mode is **SGID** (_short for: Set Group ID_), identified with `(s)` instead of `(x)` at the group level. When a file with executable code is in this mode and is executed, the created processes and resources will belong to the group of the file, not to the group of the user who started the application. When a directory is in **SGID** mode, files created within it will by default belong to the group of the directory.

The **Sticky bit** mode, identified with `(t)` instead of `(x)` at the public level, is often used for shared directories (for example **/tmp**). When a directory is in this mode, users can create files in it, but they can delete or rename only the files they own.
