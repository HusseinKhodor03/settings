# Disable macOS shell session saving
export SHELL_SESSIONS_DISABLE=1

# Load Homebrew
/opt/homebrew/bin/brew &>/dev/null && eval "$(/opt/homebrew/bin/brew shellenv)"

# Ensure Homebrew packages are preferred over system defaults
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
