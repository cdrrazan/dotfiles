# Environment: PATH, toolchains, version managers and completions.
#
# Keep the order of this file: PATH entries added later take precedence, RVM
# must be loaded before `rvm use default`, and FPATH changes must come before
# compinit.

# Homebrew installs the openvpn binary into sbin, which is not on PATH by
# default; recognize_vpn below needs it.
export PATH=$(brew --prefix openvpn)/sbin:$PATH

# Build flags so older Rubies (and native gems) compile with Apple clang,
# which treats implicit function declarations as errors.
export RUBY_CFLAGS=-DUSE_FFI_CLOSURE_ALLOC
export optflags="-Wno-error=implicit-function-declaration"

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

# HISTTIMEFORMAT is a bash variable and has no effect in zsh; use
# `history -i` (or `fc -li`) to see timestamps in zsh.
export HISTTIMEFORMAT="%d/%m/%y %T "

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
