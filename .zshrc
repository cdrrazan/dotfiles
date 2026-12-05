# ============================================================================
# ~/.zshrc: Rajan Bhattarai's zsh configuration (https://github.com/cdrrazan/dotfiles)
#
# Platform: macOS with Homebrew. Framework: oh-my-zsh + spaceship prompt.
# Install:  ln -s ~/dotfiles/.zshrc ~/.zshrc
# Check:    zsh -n ~/.zshrc   (syntax only; CI runs the same check)
#
# Order matters: nvm -> oh-my-zsh (theme + plugins) -> PATH/tool setup ->
# aliases and functions -> installer-managed blocks at the end.
# ============================================================================

#export NVM_DIR=~/.nvm
#source $(brew --prefix nvm)/nvm.sh
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
  export ZSH="$HOME/.oh-my-zsh"

# Autocomplete - Place near the top of the file
# source /Users/cdrrazan/.zsh_plugins/zsh-autocomplete

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
# spaceship lives in $ZSH_CUSTOM/themes/ (default $ZSH/custom/themes/);
# oh-my-zsh sources it from there because of this setting.
ZSH_THEME="spaceship"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
 DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git
         zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"

# Homebrew installs the openvpn binary into sbin, which is not on PATH by
# default; recognize_vpn below needs it.
export PATH=$(brew --prefix openvpn)/sbin:$PATH

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Build flags so older Rubies (and native gems) compile with Apple clang,
# which treats implicit function declarations as errors.
export RUBY_CFLAGS=-DUSE_FFI_CLOSURE_ALLOC
export optflags="-Wno-error=implicit-function-declaration"

# System Config
# brightness
# alias 100="brightness 275"

# volume
# alias uvolup='amixer -D pulse sset Master 5%+'
# alias dvoldw='amixer -D pulse sset Master 5%-'

# System Command Alias
#alias update="sudo apt-get -y update"
#alias upgrade="sudo apt-get upgrade"
#alias dist-y="sudo apt-get dist-upgrade"
#alias clean="sudo apt-get autoclean"
#alias remove="sudo apt-get autoremove"
#alias search="sudo apt-cache search"
#alias logout='pkill -u cdrrazan'
alias hidden="ls -al"
alias c="clear"
alias up="cd .."
alias home="cd ~"
alias root="cd /"

# alias full-update="/home/cdrrazan/Documents/Codes/Script/update.sh"
# alias disk-mount="/home/cdrrazan/Documents/Codes/Script/disk.sh"

# Terminal Config
#export NVM_DIR="/home/cdrrazan/.nvm"
#[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
# PROMPT="\$(~/.rvm/bin/rvm-prompt s i v g)%{$fg[yellow]%}[%*]"

[[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm" # Load RVM into a shell session *as a function*

# aliasme.
# source ~/.aliasme/aliasme.sh

# fzf alias
# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# colorLS
# alias lc='colorls --sd'

# initialize Z (https://github.com/rupa/z)
. ~/.z.sh

# nodejs
# Leftover from the Linux setup (node v9.1.0); skipped unless the file exists.
[[ -f "$HOME/.nvm/versions/node/v9.1.0/lib/node_modules/electron-forge/node_modules/tabtab/.completions/electron-forge.zsh" ]] && . "$HOME/.nvm/versions/node/v9.1.0/lib/node_modules/electron-forge/node_modules/tabtab/.completions/electron-forge.zsh"

# Shell History
# only load it for interactive shells
if [[ $- == *i* ]] && command -v shellhistory-location &>/dev/null; then
    . $(shellhistory-location)
    shellhistory enable
fi

# Tweaks for `zsh-completions`
# Note: compinit also runs in the grok and Docker blocks at the end of this
# file. Each run rebuilds the completion system and adds startup time.
if type brew &>/dev/null; then
  FPATH=$(brew --prefix)/share/zsh-completions:$FPATH

  autoload -Uz compinit
  compinit
fi

# theFUCK
# eval $(thefuck --alias fuck)

### Bashhub.com Installation
#if [ -f ~/.bashhub/bashhub.zsh ]; then
#    source ~/.bashhub/bashhub.zsh
#fi

#source ~/.commacd.sh

#source ~/.enhancd/init.sh

# GIT
# gitco
function gitco() {
    git add .
    git commit -a -m "$1"
}

# gitup
function gitup() {
    git add .
    git commit -a -m "$1"
    git push origin master
}

# git aliases
alias gl='git pull --prune'
alias glog="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"
alias gp='git push origin HEAD'
alias gd='git diff --color | sed "s/^\([^-+ ]*\)[-+ ]/\\1/" | less -r'
alias gc='git commit'
alias gco='git checkout'
alias gb='git branch'
alias gs='git status -sb' # upgrade your git if -sb breaks for you. it's fun.
alias gac='git add -A && git commit -m'
alias gcf='git log --pretty= --committer=cdrrazan --name-only  | sort -u'
alias gca='git log --author=cdrrazan'

# custom git aliases
alias gdf="git diff --dirstat=files,0 HEAD~1 | sed 's/^[ 0-9.]\+% //g'"

# oh-my-git
# source /home/cdrrazan/.oh-my-git/prompt.sh

# Apps
# alias viber='/opt/viber/Viber'
# alias atom='atom.commands.dispatch(atom.views.getView(atom.workspace), 'window:toggle-full-screen')'
# alias retro="~/Downloads/Programs/Misc/Cool-Retro-Term-1.1.1-x86_64.AppImage & disown"

# Custom Command
# make dir and cd into it.
function md() {
	mkdir -p "$@" && cd "$_";
}

# Custom Program
#alias keep="zsh .~/.gkeep/Keep"
#alias joplin="./.joplin.sh"
#alias slacky="slackadaisical"
#alias trello="/opt/trello/Trello & disown"

# Web App Development
# Jetbrains RubyMine
# alias mine="~/.local/bin/rubymine"

# MySQL Sandbox
alias msql="mysql --user=root --password=msandbox --host=127.0.0.1 --port=5724"

# Ruby on Rails
alias r="bin/rspec --format documentation"
alias bers="bundle exec rspec"

# RecognizeApp
# VPN
alias recognize_vpn="sudo openvpn --config client.ovpn --auth-user-pass --auth-retry interact"

# AWS
# Helpers for the work AWS accounts. Profiles are named recognize-<env>,
# e.g. `fire_aws_console patagonia` sets the region, selects the
# recognize-patagonia profile, signs in via SSO and opens a console with
# the project's bin/aws/shell (run it from that project's root).
### aws_region
alias aws_region="export AWS_REGION=us-west-2"

### Usage - aws_profile patagonia
function aws_profile() {
  export AWS_PROFILE=recognize-"$1"
}

### Usage - aws_sso_login patagonia
function aws_sso_login() {
  aws sso login --profile recognize-"$1"
}

### Usage - aws_console patagonia
function aws_console() {
  MEMORY_OVERRIDE=1024 bin/aws/shell "$1"
}

# --- Aggregated command ---
# Usage: fire_aws_console patagonia
fire_aws_console() {
  local env_name="$1"

  if [[ -z "$env_name" ]]; then
    echo "Usage: fire_aws_console <env_name>"
    return 1
  fi

  aws_region
  aws_profile "$env_name"
  aws_sso_login "$env_name"
  aws_console "$env_name"
}

# ngrok
alias ngrok4="ngrok http --host-header=recognizedev4.ngrok.io --subdomain=recognizedev4 50000 --basic-auth 'username:password'"

# setup
alias dev_recognize="RAILS_ENV=development bin/rake recognize:init"
alias test_recognize="RAILS_ENV=test bin/rake recognize:init"
alias planet_data="rake recognize:prep_planet"
alias initech_data="rake recognize:prep_initech"
alias office_data="rake recognize:prep_theoffice"

# Overmind 
alias local_server="overmind s -f Procfile-local.dev"
alias ngrok_server="overmind s -f Procfile.dev -p 49900"

# Multiple Server
alias recognize_server="puma --config config/puma.rb --preload -b \"ssl://127.0.0.1:50000?key=$HOME/.ssl/server.key&cert=$HOME/.ssl/server.crt\""
alias recognize_alt_server="puma --config config/puma.rb --preload -b \"ssl://127.0.0.1:50001?key=$HOME/.ssl/server.key&cert=$HOME/.ssl/server.crt\""

# Web App Deployment
# Heroku
alias heroku-deploy="git push heroku master && heroku run rake db:migrate && heroku restart"

# Path-Export
# Custom Paths
export PATH="$PATH:$HOME/learnenough/ruby/shell/"
export EDITOR="subl -w"

# ASDF VM
# . $HOME/.asdf/asdf.sh
# . $HOME/.asdf/completions/asdf.bash

#eval $(thefuck --alias)
#[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# GoLang Path
export GOROOT=/usr/local/go
export GOPATH=$HOME/go
export PATH=$GOPATH/bin:$GOROOT/bin:$PATH

# MySQL Sandbox
# Perl local::lib setup (written by `cpan`/local::lib) so Perl modules such as
# MySQL Sandbox install into ~/perl5 instead of the system Perl.
PATH="$HOME/perl5/bin${PATH:+:${PATH}}"; export PATH;
PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="$HOME/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"$HOME/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=$HOME/perl5"; export PERL_MM_OPT;

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
# export PATH="$PATH:$HOME/.rvm/bin"
export PATH="$HOME/.yarn/bin:$PATH"

# RVM into a shell session *as a function*

# VIPS for Image Processing
# Points at a libvips built from source into /usr/local (used by image
# processing gems). PYTHONPATH still targets Python 2.7 from that build.
export VIPSHOME=/usr/local
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$VIPSHOME/lib
export PATH=$PATH:$VIPSHOME/bin
export PKG_CONFIG_PATH=$PKG_CONFIG_PATH:$VIPSHOME/lib/pkgconfig
export MANPATH=$MANPATH:$VIPSHOME/man
export PYTHONPATH=$VIPSHOME/lib/python2.7/site-packages

# Initialise zulu plugin manager
# source "${ZULU_DIR:-"${ZDOTDIR:-$HOME}/.zulu"}/core/zulu"
# zulu init

# xrandr function
# X11-only (Linux, from the Dell/Ubuntu setup); these do nothing useful on macOS.
alias monitor="xrandr --output HDMI-0 --scale 1.5x1.5"
alias display-x="xrandr --dpi 120"
alias brightness="xrandr --output eDP-1-1 --brightness 0.7"
alias dellmon="xrandr --output HDMI-0 --scale 1.2x1.2"

# SERVER SH
alias alpha="rails s"
alias delta="rails s -p 3001"
alias foxtrot="rails s -p 3002"
alias zulu="rails s -p 3003"

# Temporary Alias
alias rs="git checkout master && rvm use 2.3.1 && rails s"
alias rr="git checkout rb-upgrade-version && rvm use 2.6.5 && rails s"
alias process="rake db:drop && rake db:create && rake db:migrate && rake db:seed && rake demo:populate_client_accounts[demo] && rake fetch_companies['demo']"

# HISTTIMEFORMAT is a bash variable and has no effect in zsh; use
# `history -i` (or `fc -li`) to see timestamps in zsh.
export HISTTIMEFORMAT="%d/%m/%y %T "

# Linux-only path (eDEX-UI AppImage on an external drive).
alias fancy='/media/cdrrazan/dev1/Programs/Misc/eDEX-UI.Linux.x86_64.AppImage'

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
# export PATH="$PATH:$HOME/.rvm/bin"
# export PATH="/usr/local/opt/openssl@1.1/bin:$PATH"
export PATH="/opt/homebrew/opt/mysql@5.7/bin:$PATH"

# Temp Aliases
# Select RVM's default Ruby silently in every new shell.
rvm use default &> /dev/null
export PATH="/usr/local/opt/openssl/bin:$PATH"
export PATH="/opt/homebrew/opt/openssl@1.1/bin:$PATH"
export PATH="/opt/homebrew/opt/mysql@8.0/bin:$PATH"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# AI
# Resume a Claude Code session by its ID: cr <session-id>
cr() {
  claude --resume "$1"
}

# ── Hubaru release helpers ─────────────────────────────────────────────────
# Open a develop -> main release PR with a title + body generated from the
# commits develop is ahead by. Run from inside the repo.
release-pr() {
  git push origin develop || return 1
  git fetch origin --quiet
  local range="origin/main..develop"
  local count
  count=$(git rev-list --no-merges --count "$range")
  if [ "$count" -eq 0 ]; then
    echo "develop has nothing new over main — nothing to release."
    return 1
  fi

  # Emit a "#### heading" + bulleted, SHA-prefixed commit list for one conventional
  # type group, but only if it has commits. $2 is a type-alternation regex.
  _rp_section() {
    local items
    items=$(git log --no-merges "$range" --pretty='%h %s' | grep -E " ($2)(\(|:)")
    [ -n "$items" ] && printf '#### %s\n%s\n\n' "$1" "$(print -r -- "$items" | sed 's/^/- /')"
  }

  local title body
  title="release/$(date +%Y%m%d) — ${count} commit(s) | Dev"
  body=$(
    printf '## 🎉 Release day | By @cdrrazan\n\n%s commit(s) develop → main. Merging deploy sthe fresh changes!.\n\n---\n\n' \
      "$count"
    _rp_section "🚀 Features"          "feat"
    _rp_section "🐛 Fixes"             "fix"
    _rp_section "🧹 Chores & CI"       "chore|ci|build"
    _rp_section "♻️ Refactor & Style"  "refactor|style|perf"
    _rp_section "📝 Docs & Tests"      "docs|test"
    # Commits that don't follow a conventional type prefix.
    local other
    other=$(git log --no-merges "$range" --pretty='%h %s' \
              | grep -vE " (feat|fix|chore|ci|build|refactor|style|perf|docs|test)(\(|:)")
    [ -n "$other" ] && printf '#### 📦 Other\n%s\n' "$(print -r -- "$other" | sed 's/^/- /')"
  )
  unfunction _rp_section

  gh pr create --base main --head develop --title "$title" --body "$body"
}

# After a release PR is merged, main moves ahead — fast-forward develop back up
# so the next release PR shows only genuinely new work.
sync-develop() {
  git fetch origin --quiet || return 1
  git checkout develop || return 1
  if git merge --ff-only origin/main; then
    git push origin develop
  else
    echo "Cannot fast-forward (squash merge or diverged). Resolve manually:"
    echo "  git merge origin/main   # then: git push origin develop"
    return 1
  fi
}

# Installer-managed blocks below: tools rewrite these lines on update, so
# keep manual edits outside them.
# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<

# Added by Antigravity IDE
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=("$HOME/.docker/completions" $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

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
