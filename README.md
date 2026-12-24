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

# Global agent instructions
The `agents` package provisions a global AGENTS.md (`agents/AGENTS.md`) to coding agents: Vibe (`~/.vibe/AGENTS.md`), Zed (`~/.config/zed/AGENTS.md`) and pi (`~/.pi/agent/AGENTS.md`).

Each agent gets a symlink to the shared file. The `agents/.stow-local-ignore` file keeps the shared file itself out of the home directory.

Install an agent before running `stow`; otherwise stow links the tool's whole config directory into this repository.

TODO: link the same file for further agents after installing them:
- OpenCode: `~/.config/opencode/AGENTS.md`

# Components
- vim
- tmux
- bash
- starship
- git
- ghostty
- agents
