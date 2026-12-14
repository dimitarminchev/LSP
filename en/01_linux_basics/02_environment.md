## Working Environment

The working environment consists of a Linux server with a real Internet Protocol address **46.10.253.12** and multiple Windows clients. Clients access the server through a remote terminal, similar to [Telnet](https://en.wikipedia.org/wiki/Telnet), but over the secure [SSH](https://en.wikipedia.org/wiki/Secure_Shell) protocol.

![02_environment.png](02_environment.png)  
 
Telnet was developed in 1969, starting with [RFC 15](https://tools.ietf.org/html/rfc15), expanded in [RFC 854](https://tools.ietf.org/html/rfc854), and standardized as an internet standard [STD 8](https://en.wikipedia.org/wiki/STD_8) by the [Internet Engineering Task Force](https://en.wikipedia.org/wiki/Internet_Engineering_Task_Force), one of the first internet standards. Telnet provides access to the command-line interface of remote network devices and/or operating systems. Due to serious security concerns when using Telnet over an open network like the Internet, its use for this purpose has significantly decreased in favor of SSH.

SSH uses public key cryptography to authenticate the remote computer and to allow it to authenticate the user if necessary. The protocol is commonly used to log into a remote machine and execute commands. It can also transfer files using the related protocols SFTP (_SSH File Transfer Protocol_) and SCP (_Secure Copy Protocol_).

The system software of the operating system includes **shell**, **text editor**, **compiler**, **debugger**, **tools** and **daemons**.
