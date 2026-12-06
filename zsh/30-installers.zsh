# Installer-managed blocks (grok, Antigravity IDE, Docker Desktop).
# Loaded after 20-environment.zsh so their PATH entries keep the same
# precedence as before. Installers may append to ~/.zshrc instead of this file
# on update; move any such lines here, and drop any compinit call they add
# (35-completions.zsh runs it once for everything).

# Installer-managed blocks below: tools rewrite these lines on update, so
# keep manual edits outside them.
# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
# <<< grok installer <<<

# Added by Antigravity IDE
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=("$HOME/.docker/completions" $fpath)
# End of Docker CLI completions
