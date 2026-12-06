# Completion system: initialise it once, after every fpath change.
#
# 20-environment.zsh (zsh-completions) and 30-installers.zsh (grok, Docker)
# only extend fpath. Each of them used to run compinit itself, which rebuilt
# the completion system three extra times on every shell start. oh-my-zsh
# still runs its own compinit earlier, before these fpath entries exist.
autoload -Uz compinit
compinit
