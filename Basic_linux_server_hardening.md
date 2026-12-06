# Basic linux server hardening

**the purpose of this document is to make basic debian based minimal linux servers hardening simple**.

## 1- Setting up the environment

First, we need to make sure our environment is set, assume we log in as root we need to check if we have repos configured to check use the following command:

```bash
nano /etc/apt/sources.list
```

what the command does is it uses nano which is **command-line text editor** to display content of sources.list press `ctrl` + `x` to leave.

depending on your distribution, run the following command to see your distro version:

```bash
cat /etc/os-release
```

then do the following google search **`"<distro name>" "<version/codename>" official repositories`** (or `sources.list`  )  copy paste those into your `/etc/apt/sources.list`

then run the following commands:

```bash
apt update && apt upgrade
apt install ufw
apt install openssh-server
```

well, with that we updated our repositories and upgraded our packages then we installed 

ufw (uncomplicated firewall) and ssh.

now `reboot` to apply the changes.

## 2- Making working user

So now we will set up our user, type the following command:

```bash
adduser <username> #change <username> with your desired username
```

**note:** adduser is debian most preferred way for making a user because by default they get a password and a home directory you can use `useradd` as well if you want to.

now we will make our user a super one ! 

```bash
usermod -aG sudo <username> #change <username> with your username
```

now we should have a working superuser.

## 3- Securing root

Assuming root is password-less we will give it a password by using the following command:

```bash
passwd
```

then enter your desired password.

## 4- Enable SSH

Now we will enable ssh with systemctl, run the following command:

```bash
systemctl enable --now ssh 
```

now we will be able to ssh into our server, let's quicly check so run the following command:

```bash
systemctl status ssh
```

## 5- Running the ufw

Now we will set up our firewall to accept only ssh:

```bash
ufw allow 22/tcp
```

Now port 22 (the standard for ssh) is open, we will enable the ufw:

```bash
ufw enable
```

## conclusion

Now your server is hardened enough to protect against external attacks but there's room for improvment, but for now this is really what a minimal server would need.

if you want to practice what we went over you can head to `IwantToParctice.md` it has a link to install a `debian-no-cloud.qcow2` it also contains a break down to how to setup it up as a VM on **Oracale**, **KVM / QEMU** and **VMware**  .
