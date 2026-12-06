# Automated Basic Server Hardening Script

**This script automates everything covered in the main guide (`README.md`) so you don't have to type every command manually.**

Assuming you are logged into a fresh Debian-based server as `root`, this script will set up your repositories, update your system, install essential tools, create a working superuser, secure root, and configure your firewall in one go.

## What the script does

1. **Checks your OS:** Displays your distro name and version codename so you know what repositories to search for.
2. **Backs up & updates `sources.list`:** Safely backs up your current `sources.list` and lets you paste your official repository lines directly into it.
3. **Updates & installs packages:** Runs `apt update` and `apt upgrade`, then installs `ufw`, `openssh-server`, and `sudo` automatically without pop-up interruptions.
4. **Creates a superuser:** Asks for a username, sets up the user with `adduser`, and adds t/BasicServerHardening$ ls
   Basic_linux_server_hardening.md  IwantToParctice.md  README.md  setup.shhem to the `sudo` group.
5. **Secures root:** Prompts you to set a password for the `root` account (and retries automatically if you make a typo).
6. **Enables SSH & UFW:** Starts the SSH service, allows port `22/tcp` through the firewall so you don't get locked out, and enables `ufw`.

## How to use it

First, make sure the script has execute permissions:

```bash
chmod +x setup.sh # change setup.sh to whatever you named the script
```

Then run it as `root`:

```bash
./setup.sh
```

**Note:** When the script asks for your repository list, paste the lines, press `Enter`, and then press `Ctrl` + `D` to continue. Also, before closing your root session, open a new terminal and test logging in with your new user!

## Want to do it manually?

If you want to understand every step in detail or do it yourself, check out the manual guide in the main document, or head over to `IwantToParctice.md` to spin up a test VM and pra/BasicServerHardening$ ls
Basic_linux_server_hardening.md  IwantToParctice.md  README.md  setup.shctice safely.

## Support

If this guide or script saved you some time, feel free to star the repo or send a tip via BNB (BEP-20):

- **BNB Smart Chain (BEP-20):** `0x5a183cdc952706b02b94ebce6fb0388ef703fcfa`


