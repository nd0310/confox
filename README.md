# Confox
Simple script that automatically connects you to the utsa fox servers


## Installation

1. Download deps (see **Dependencies** section)
  - Debian / Ubuntu: `sudo apt install gp-saml-gui`
2. define AT LEAST the `FOX_USER` environment variable
  - you can make it permanent by adding `export FOX_USER=<abc123>` somewhere in your `~/.bashrc`
3. run `sudo cp ./confox.sh /usr/bin/confox`
  - alternatively `sudo ln -s ./confox.sh /usr/bin/confox` if you want to symlink it
4. run `sudo chmod +x /usr/bin/confox`
5. run `$ confox`



## Dependencies

### Debian / Ubuntu
`$ sudo apt install gp-saml-gui`

### Arch
`$ sudo pacman -S sudo openssh coreutils`
  
`gp-saml-gui` comes from the arch user repository
  - if you have an aur helper use `gp-saml-gui-git` (Ex. `$ yay -S gp-saml-gui-git`)
  - manually using `makepkg`
    - `$ sudo pacman -S base-devel`
    - `$ git clone https://aur.archlinux.org/gp-saml-gui-git.git`
    - `$ cd gp-saml-gui-git`
    - `$ makepkg -si`

### Full listing

### Coreutils
- bash
- grep
- echo

#### Standard tools (probably already installed with your distro)
- `ssh`: from **OpenSSH**
- `sudo`: from **sudo**

### Non-Standard (does not come installed but probably in your package manager)
- `gp-saml-gui`
  - can also be obtained from `https://github.com/dlenski/gp-saml-gui`


## Usage
```
Usage: confox [OPTION]...
Connect to utsa fox servers

Options:
  -h                  Print this message then exit
  -u <FOX_USER>       Define the username to use when connecting to the servers
  -a <UTSA_VPN_ADDR>  Define the ip or url to use when connecting with openconnect
  -s <FOX_IPS>        Define the ips to use for fox servers (comma separated)

Environment variables:
  FOX_USER            Default user to use for authentication
  UTSA_VPN_ADDR       Default vpn address to use when authenticating with openconnect
  FOX_IPS             Default server ips to use with ssh
```
## Installation
