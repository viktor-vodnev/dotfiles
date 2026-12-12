# .bash_profile
# Read by bash for login shells. When this file exists, .profile is not read
# by bash, so it delegates to .profile instead of duplicating its logic.

# Read the login shell configuration
if [ -f "$HOME/.profile" ]; then
    . "$HOME/.profile"
fi
