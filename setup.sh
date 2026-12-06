#!/bin/bash
set -e # Stop immediately if an error occurs

# 1. Show clean OS info
echo "--- Server OS Info ---"
grep -E '^(PRETTY_NAME|VERSION_CODENAME|ID)=' /etc/os-release
echo "----------------------"

# 2. Backup existing sources.list (just in case)
[ -f /etc/apt/sources.list ] && cp /etc/apt/sources.list /etc/apt/sources.list.bak

# 3. Capture multi-line repository paste
echo ""
echo "Search: '<distro> <codename> official repositories sources.list'"
echo "Paste your sources below. Press ENTER, then Ctrl+D when finished:"
cat >> /etc/apt/sources.list

# 4. Update and install packages non-interactively
echo "Updating system and installing UFW & OpenSSH..."
export DEBIAN_FRONTEND=noninteractive # Prevents pop-up configuration menus
apt-get update
apt-get upgrade -y
apt-get install -y ufw openssh-server sudo

# 5. Add a user and make them super !
read -rp "Provide your username:" username
adduser "$username"
usermod -aG sudo "$username"
echo "Congrats $username is a superuser !"

# 6. Add a password for root (retries automatically if passwords don't match)
echo "Set a new password for root:"
until passwd; do
    echo "Passwords did not match or failed. Please try again..."
done

# 7. enable ssh
echo "Enabling ssh"
systemctl enable --now ssh

# 8. Pre-configure UFW safely so you don't get locked out
ufw allow 22/tcp
ufw enable
echo ""
echo "Done! your server is now hardened !"
