#!/bin/bash
set -euo pipefail

# Ensure the script is run as root
if [ "$(id -u)" -ne 0 ]; then
    echo "Please run this script as root (e.g., sudo ./setup.sh or as root)." >&2
    exit 1
fi

# 1. Show clean OS info
echo "--- Server OS Info ---"
grep -E '^(PRETTY_NAME|VERSION_CODENAME|ID)=' /etc/os-release || true
echo "----------------------"

# 2. Backup existing sources.list (just in case)
if [ -f /etc/apt/sources.list ]; then
    cp /etc/apt/sources.list /etc/apt/sources.list.bak
fi

# 3. Capture multi-line repository paste from the terminal without killing stdin
echo ""
echo "Search: '<distro> <codename> official repositories sources.list'"
echo "Paste your sources below. Press ENTER on a new line, then Ctrl+D when finished:"
cat >> /etc/apt/sources.list < /dev/tty

# 4. Update and install packages non-interactively
echo "Updating system and installing UFW & OpenSSH..."
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get upgrade -y
apt-get install -y ufw openssh-server sudo

# 5. Add a user and make them a superuser
while true; do
    read -rp "Provide your username: " username < /dev/tty
    if [ -n "$username" ]; then
        break
    fi
    echo "Username cannot be empty. Try again."
done

adduser "$username" < /dev/tty
usermod -aG sudo "$username"
echo "Congrats $username is a superuser!"

# 6. Set a password for root (retries automatically if passwords don't match)
echo "Set a new password for root:"
until passwd root < /dev/tty; do
    echo "Passwords did not match or failed. Please try again..."
done

# 7. Enable SSH
echo "Enabling SSH..."
systemctl enable --now ssh

# 8. Pre-configure UFW safely so SSH stays accessible
ufw allow 22/tcp
ufw --force enable
echo ""
echo "Done! Your server is now hardened!"
