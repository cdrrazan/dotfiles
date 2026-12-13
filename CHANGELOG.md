# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
No versions have been tagged yet.

## [Unreleased]

### Added

- `.gitignore` (ignores tmux-resurrect snapshots), `.gitattributes` (LF
  normalisation, vendored paths) and `.editorconfig`.
- `CODEOWNERS` and a pull request template.
- `CONTRIBUTING.md` and `CLAUDE.md`; `CLAUDE.local.md` is gitignored.
- CI workflow: `zsh -n` on `.zshrc` and each `zsh/*.zsh`, a stubbed load of the
  zsh config, tmux loads `tmux/tmux.conf` and `tmux/tmux.conf.local`, syntax checks
  on the bundled plugin scripts.
- Dependabot for GitHub Actions.
- Explanatory comments in `.zshrc`, `tmux/tmux.conf.local` and the plugin block of
  `tmux/tmux.conf`.

### Changed

- **Breaking for existing installs:** tmux files moved into `tmux/`
  (`tmux/tmux.conf`, `tmux/tmux.conf.local`, `tmux/plugins/`). `~/.tmux` is now a
  real directory with only `~/.tmux/plugins` linked to the repo. Re-create the
  symlinks after pulling (README > Installation > Upgrading from the old layout).
- `compinit` runs once, in `zsh/35-completions.zsh`, after every fpath change,
  instead of three extra times on each shell start.
- `.zshrc` replaced with the current macOS (Homebrew) version.
- `.zshrc` split into `zsh/00-nvm.zsh` … `zsh/80-linux-legacy.zsh`; `.zshrc` is now a
  loader that follows its own symlink and sources them in order. Resulting shell state
  (PATH, FPATH, exports, aliases, functions) is unchanged.
- `.zshrc` paths use `$HOME` instead of `/Users/cdrrazan` and `/home/cdrrazan`.
  On macOS the Perl local::lib block now points at `~/perl5`.
- README rewritten: requirements, install and symlink steps, alias and
  function reference, tmux keys, credits.

### Fixed

- Typo in the `release-pr` PR body ("deploy sthe" -> "deploys the").
- `md` now changes into the new directory instead of trying to run it.
- `aws_console` no longer also defines a stray `functionm` function.
- `msql` connects with its full options again; the unquoted duplicate that
  reduced it to plain `mysql` (and created junk aliases) is gone.
- The spaceship theme is loaded once instead of twice.
- Removed the shadowed `gca='git commit -a'` definition (`gca` stays
  `git log --author=cdrrazan`) and the no-op `plugins=( ... git-extra-commands )`.

### Removed

- 409 committed tmux-resurrect session snapshots (still in git history).
- Empty `.tmux/.tmux.conf`.
