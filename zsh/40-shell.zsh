# Shell shortcuts and general-purpose functions.

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Shell shortcuts
alias hidden="ls -al"
alias c="clear"
alias up="cd .."
alias home="cd ~"
alias root="cd /"

# Custom Command
# make dir and cd into it.
function md() {
	mkdir -p "$@" && cd "$_";
}

# AI
# Resume a Claude Code session by its ID: cr <session-id>
cr() {
  claude --resume "$1"
}

# Generate a per-service email alias with a random 4-char suffix.
# Usage:   mkalias <service> <domain>
# Example: mkalias 1Password rajan.com  →  1password.k7m3@rajan.com (copied to clipboard)
mkalias() {
  if [[ $# -lt 2 ]]; then
    echo "usage: mkalias <service> <domain>"
    echo "   ex: mkalias 1Password rajan.com"
    return 1
  fi

  local svc domain chars addr

  svc=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | tr -cd 'a-z0-9')

  domain=$(printf '%s' "$2" | tr '[:upper:]' '[:lower:]')
  domain=${domain#@}

  if [[ -z $svc ]]; then
    echo "error: service name is empty after cleanup"
    return 1
  fi

  if [[ ! $domain =~ '^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$' ]]; then
    echo "error: '$2' doesn't look like a valid domain (ex: rajan.com)"
    return 1
  fi

  chars=$(LC_ALL=C tr -dc 'abcdefghjkmnpqrstuvwxyz23456789' </dev/urandom | head -c 4)

  addr="${svc}.${chars}@${domain}"
  echo "$addr"

  if (( $+commands[pbcopy] )); then
    printf '%s' "$addr" | pbcopy
  elif (( $+commands[wl-copy] )); then
    printf '%s' "$addr" | wl-copy
  elif (( $+commands[xclip] )); then
    printf '%s' "$addr" | xclip -selection clipboard
  fi
}
