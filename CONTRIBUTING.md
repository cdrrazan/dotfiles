# Contributing

These are personal dotfiles, so most changes come from me. Fixes and suggestions are
still welcome: open an issue or a pull request.

## Setup

Clone the repo and follow [README > Installation](README.md#installation). Changes go
live in a new shell (`exec zsh`) or after a tmux reload (`prefix r`), because `~/.zshrc`,
`~/.tmux.conf`, `~/.tmux.conf.local` and `~/.tmux/plugins` link back to the repo.

## Where changes go

| Change | File |
|---|---|
| PATH, toolchains, version managers | `zsh/20-environment.zsh` |
| Lines an installer appended to `~/.zshrc` | Move them to `zsh/30-installers.zsh` |
| Completions (`fpath`) | `zsh/20-environment.zsh` or `zsh/30-installers.zsh`; never call `compinit` again, `zsh/35-completions.zsh` runs it once |
| Aliases and functions | The matching topic file (`40-shell`, `50-git`, `60-rails`, `70-work`), or a new `zsh/NN-name.zsh` |
| tmux behaviour, theme, status bar | `tmux/tmux.conf.local` |
| tmux plugins | The plugin block at the end of `tmux/tmux.conf` |

Leave the vendored code alone: `tmux/tmux.conf` (oh-my-tmux, apart from its plugin block)
and everything under `tmux/plugins/` are upstream files.

## Style

- `.editorconfig` sets the formatting: UTF-8, LF, final newline, 2-space indent for zsh,
  shell and YAML files.
- New `zsh/` files use a two-digit prefix. Files before `40-` change shell state, so their
  order matters; files from `40-` on only define aliases and functions.
- Comments explain *why* (an ordering constraint, a workaround), not *what*.
- No secrets, tokens, passwords or machine-specific paths. Use `$HOME`, not a hard-coded
  home directory.

## Checks

CI (`.github/workflows/ci.yml`) runs on every push and pull request. Run the same syntax
check locally before you open a PR:

```bash
for f in .zshrc zsh/*.zsh; do zsh -n "$f"; done
```

CI also loads the zsh config in a stubbed home directory, sources both tmux files in an
isolated tmux server, and syntax-checks the bundled plugin scripts. See
[README > Checking changes](README.md#checking-changes) for the local tmux check.

## Branches and commits

- Branch from `master`. Name branches `type/short-description`, e.g. `fix/md-cd`.
- Use [Conventional Commits](https://www.conventionalcommits.org): `feat:`, `fix:`,
  `refactor:`, `docs:`, `chore:`, `ci:`, `build:`, `perf:`, with a scope where it helps
  (`fix(zsh): …`, `refactor(tmux): …`).
- One concern per commit.
- Add a line to `CHANGELOG.md` under **Unreleased** for anything that changes how the
  shell or tmux behaves.

## Pull requests

Fill in the pull request template, keep the change focused, and make sure CI is green.
