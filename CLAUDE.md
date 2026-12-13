# CLAUDE.md

Project instructions for Claude Code. Follow everything here unless Rajan says otherwise in the session. Personal, uncommitted overrides go in `CLAUDE.local.md` (gitignored).

*Template source: `~/.claude/templates/CLAUDE.md`. Its rules mirror `~/.claude/rules/dev.md`; change both together.*

## Project

- **Name:** dotfiles
- **What it is:** Rajan's zsh (oh-my-zsh + spaceship) and tmux (oh-my-tmux + tpm, tmux-resurrect, tmux-continuum) configuration for macOS with Homebrew
- **Repo:** `cdrrazan/dotfiles` · **Visibility:** public
- **Stack:** zsh 5.9 · tmux 3.x · oh-my-zsh · oh-my-tmux · GitHub Actions (Ubuntu runner)
- **Live / demo:** none
- **Author:** Rajan Bhattarai (@cdrrazan) · github@rajan.dev

## Layout

- `.zshrc` is only a loader: it resolves its own symlink and sources `zsh/*.zsh` in file-name order.
- `zsh/00-…35-*.zsh` change shell state (nvm, oh-my-zsh, PATH, installers, `compinit`); their order matters. `zsh/40-…80-*.zsh` only define aliases and functions.
- `compinit` runs once, in `zsh/35-completions.zsh`. Never add another call.
- `tmux/tmux.conf` is upstream oh-my-tmux, unedited except for the plugin block at its end. Personal tmux changes go in `tmux/tmux.conf.local`.
- `tmux/plugins/` is vendored upstream code (tpm, tmux-resurrect, tmux-continuum, MIT). Don't edit or lint it.
- Install links: `~/.zshrc`, `~/.tmux.conf`, `~/.tmux.conf.local`, `~/.tmux/plugins` (see README > Installation).

## Commands

There is no test suite or linter (shellcheck doesn't support zsh). These are the checks CI runs; the first is safe to run locally:

```bash
for f in .zshrc zsh/*.zsh; do zsh -n "$f"; done                      # zsh syntax check
git ls-files 'tmux/plugins/*.sh' | while read -r f; do bash -n "$f"; done  # plugin script syntax
```

CI (`.github/workflows/ci.yml`) also loads the zsh config in a stubbed `$HOME` and sources both tmux files in an isolated tmux server. Don't start or kill tmux sessions locally to verify; leave that to CI or ask Rajan.

## How to work in this repo

1. **Before finishing any task:** the `zsh -n` loop passes, and docs are updated (README alias tables and layout, CONTRIBUTING, CHANGELOG `Unreleased`) if aliases, requirements, install steps or behaviour changed.
2. **Commit only when Rajan asks** ("commit", "commit this"; an approved `/rsynk-dev-ship` plan counts), then in small, atomic commits. If Rajan says "don't commit", "I'll commit" or "review only", leave changes unstaged and hand back suggested commit messages instead. One concern per commit, using Conventional Commits with a scope where it helps:
   `feat:` `fix:` `refactor:` `docs:` `style:` `chore:` `build:` `ci:` `perf:`
   Example: `fix(zsh): make md cd into the new directory`
3. **Branches:**
   - **Base branch:** `master` (the repo's default; there is no `develop` or `main`).
   - **Never commit directly to `master`.** Always: create branch → commit → push → open a PR into `master`. Only exception: Rajan explicitly says "commit to master" (or "straight to main/master"); then commit and push that one time.
   - **Branch name:** `type/desc` (e.g. `fix/md-cd`), or `type/TICKET-desc` with a ticket.
   - **Push and PRs need Rajan's OK.** Never force-push, never merge a PR.
4. **Ask before:** renaming or removing an alias or function, changing the install layout (symlink targets), adding a required tool, or editing vendored files.
5. **Lead with one recommendation** and its reason; Rajan confirms decisions that shape scope or structure.
6. **Don't guess.** If context is missing, ask. Never invent URLs, credentials, version history or features in docs.

## Code standards

- **Names:** `snake_case` or `kebab-case` for functions and aliases, matching the file's existing style. Topic files use a two-digit prefix: `NN-topic.zsh`.
- **Comments explain *why*, not *what*:** ordering constraints, workarounds, edge cases. No noise comments. When you change config, update its comments in the same commit.
- **No hard-coded home paths:** use `$HOME`. No secrets, tokens or passwords.
- **Installer-managed blocks** (`# >>> … >>>`) in `zsh/30-installers.zsh` are rewritten by tools on update; keep manual edits outside them.
- Formatting follows `.editorconfig` (UTF-8, LF, 2-space indent for zsh, shell and YAML).

## Required repo files

Dotfiles repo: no code of conduct, security policy, issue templates or funding.

| File | Purpose |
|---|---|
| `README.md` | Requirements, installation and symlinks, zsh layout, alias reference, tmux keys, checks, structure, credits |
| `LICENSE` | Apache-2.0 (kept from the original repo) |
| `CONTRIBUTING.md` | Where changes go, style, checks, commits |
| `CHANGELOG.md` | Keep a Changelog. Add entries under `Unreleased` as you go. |
| `.github/PULL_REQUEST_TEMPLATE.md` | Summary, type, checklist |
| `.github/CODEOWNERS` | `* @cdrrazan` |
| `.github/workflows/ci.yml` | zsh syntax + load, tmux load, plugin script syntax |
| `.github/dependabot.yml` | Weekly GitHub Actions updates, grouped minor/patch, limit 5 |
| `.editorconfig`, `.gitignore`, `.gitattributes` | Formatting, ignored session snapshots, LF line endings, vendored paths |

## Definition of done

- [ ] `zsh -n` passes on `.zshrc` and every `zsh/*.zsh`
- [ ] README / CONTRIBUTING updated if aliases, requirements or install steps changed
- [ ] `CHANGELOG.md` `Unreleased` entry added for behaviour changes
- [ ] Atomic Conventional Commits, no secrets committed
- [ ] CI green

## Never

- Commit secrets, tokens, `.env` files or tmux-resurrect session snapshots
- Force-push, or commit directly to `master` (unless Rajan explicitly says so)
- Mix unrelated changes in one commit
- Edit `tmux/tmux.conf` outside its plugin block, or anything under `tmux/plugins/`
- Write placeholder images, fake badges, or invented docs content
- Start, stop or restart tmux, servers or background processes unless asked
