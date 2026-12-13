# Machine-local environment: secrets and per-host overrides live in
# ~/.bashrc.local, which is kept out of version control. Copy
# ~/.bashrc.local.example to ~/.bashrc.local to get started.
if [ -f "$HOME/.bashrc.local" ]; then
    . "$HOME/.bashrc.local"
fi
