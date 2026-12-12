# .profile
# Read by login shells when .bash_profile is absent and by the display
# manager to build the session environment.

# Read the interactive shell configuration when running bash
if [ -n "$BASH_VERSION" ]; then
    if [ -f "$HOME/.bashrc" ]; then
        . "$HOME/.bashrc"
    fi
fi

# Keep the user's private bin directories in PATH for sessions that do not
# read the bash configuration, e.g. the display manager
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$HOME/.local/bin:$PATH" ;;
esac
case ":$PATH:" in
    *":$HOME/bin:"*) ;;
    *) PATH="$HOME/bin:$PATH" ;;
esac
export PATH
