# ============================================================================
# ~/.zshrc: Rajan Bhattarai's zsh configuration (https://github.com/cdrrazan/dotfiles)
#
# Platform: macOS with Homebrew. Framework: oh-my-zsh + spaceship prompt.
# Install:  ln -s ~/dotfiles/.zshrc ~/.zshrc
# Check:    for f in ~/.zshrc ~/dotfiles/zsh/*.zsh; do zsh -n "$f"; done
#           (zsh -n only checks its first argument; CI runs the same loop)
#
# This file is only a loader. The configuration lives in zsh/*.zsh next to the
# real (symlink-resolved) location of this file, and is sourced in file-name
# order:
#   00-nvm  10-oh-my-zsh  20-environment  30-installers  35-completions
#   (order matters)
#   40-shell  50-git  60-rails  70-work  80-linux-legacy  (aliases/functions)
# Set ZSH_CONFIG_DIR before this runs to load the files from somewhere else.
# ============================================================================

# ${(%):-%x} is the path of this file; :A resolves the ~/.zshrc symlink into
# the repo, :h takes its directory.
ZSH_CONFIG_DIR="${ZSH_CONFIG_DIR:-${${(%):-%x}:A:h}/zsh}"

# (N): no error if the directory is missing or empty.
for zsh_config_file in "$ZSH_CONFIG_DIR"/*.zsh(N); do
  source "$zsh_config_file"
done
unset zsh_config_file
