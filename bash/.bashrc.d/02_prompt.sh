# Enable starship prompt
if command -v starship >/dev/null 2>&1; then
    # Source starship configuration file
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
fi
