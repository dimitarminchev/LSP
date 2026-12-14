## Linux Basics Exercise

Practice the materials from the topic by completing the tasks presented below.

### 1. SSH

Using the program **PuTTY**, establish a remote connection to the working server at address **46.10.253.12**. For the username and password, use those provided by the instructor. Alternatively, you can log in with the username **students** and password **password123**.

### 2. FTP

Using the program **FileZilla**, establish a remote connection to the working server at address **46.10.253.12**. Upload the file **basic-text.pdf** to the user's home folder. You can download it from the Internet at the address **[https://sample-files.com/downloads/documents/pdf/basic-text.pdf](https://sample-files.com/downloads/documents/pdf/basic-text.pdf)**. For the username and password, use those provided by the instructor. Alternatively, you can log in with the username **students** and password **password123**.

### 3. Terminal

- Start by changing your password;
- Go to the home folder **~** of the current user;
- Create a new folder **chapter1** for the exercises from this lecture;
- Go to the folder **chapter1**;
- Download the file **basic-text.pdf** from the Internet;
- Check if the file **basic-text.pdf** is present in the folder;
- Create a file **listing.txt**, which contains a list of the files from the folder **/sbin**;
- Open the last file with the text editor **nano** and add your names at the beginning of the file;
- Create a link to the directory **/home/students/**.

Sample sequence of terminal commands for the user **students**:

```
passwd
cd ~
mkdir /home/students/chapter1
cd /home/students/chapter1
wget https://sample-files.com/downloads/documents/pdf/basic-text.pdf
ls /home/students/chapter1/basic-text.pdf
ls -l /sbin/ > /home/students/chapter1/listing.txt
nano /home/students/chapter1/listing.txt
cd ~
ln -s /home/students/ shared
```
