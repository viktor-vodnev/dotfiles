# About
This repository contains configuration files for tools that I install on all of my Linux machines and use on a daily basis.

# Installation
Clone the repo
```bash
git clone https://github.com/viktor-vodnev/dotfiles.git ~/Development/dotfiles
cd ~/Development/dotfiles
```

I manage dotfiles with GNU Stow. Provision can be done with single command:
```bash
stow -t ~ */
```
or link only selected packages:
```bash
stow -t ~ bash vim
```
The `*/` glob limits the call to package directories, so top-level files like this README are skipped. Stow refuses to overwrite existing files, so conflicting ones (e.g. a stock `~/.bashrc`) have to be removed first.

# Local overrides
Secrets and per-machine settings are not tracked in this repository. The bash package sources `~/.bashrc.local` last. To get started:
```bash
cp ~/.bashrc.local.example ~/.bashrc.local && chmod 600 ~/.bashrc.local
```
Then fill in the real values.

# Components
- vim
- tmux
- bash
- starship
- git
- ghostty
