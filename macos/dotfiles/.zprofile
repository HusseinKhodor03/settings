# Disable macOS shell session saving
export SHELL_SESSIONS_DISABLE=1

# Load Homebrew on Apple Silicon
_brew_prefix=/opt/homebrew
# Prepend /usr/bin only for brew so shellenv emits output even when Homebrew leads PATH.
if [[ -x "$_brew_prefix/bin/brew" ]] &&
   [[ ${HOMEBREW_PREFIX:-} != "$_brew_prefix" ||
      "$PATH:" != "$_brew_prefix/bin:$_brew_prefix/sbin:"* ]] &&
   _brew_env=$(PATH="/usr/bin:$PATH" "$_brew_prefix/bin/brew" shellenv zsh) &&
   [[ -n $_brew_env ]]; then
  path=("${(@)path:#$_brew_prefix/(bin|sbin)}")
  eval "$_brew_env"
fi
unset _brew_prefix _brew_env
