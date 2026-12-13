# dotfiles: zsh and tmux Configuration for macOS

[![CI](https://github.com/cdrrazan/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/cdrrazan/dotfiles/actions/workflows/ci.yml)
[![License: Apache 2.0](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)

> Rajan Bhattarai's dotfiles: an oh-my-zsh `.zshrc` with the spaceship prompt, git and Rails shortcuts, plus an oh-my-tmux setup with session save and restore.

These **dotfiles** configure **zsh** (oh-my-zsh, spaceship, zsh-autosuggestions) and
**tmux** (oh-my-tmux with tmux-resurrect and tmux-continuum). The zsh config targets
**macOS with Homebrew**. It started on a Dell laptop running Ubuntu, and a few Linux-only
aliases from that setup remain, marked in the file.

## Table of contents

- [What's included](#whats-included)
- [Requirements](#requirements)
- [Installation](#installation)
- [zsh layout](#zsh-layout)
- [zsh: aliases and functions](#zsh-aliases-and-functions)
- [tmux](#tmux)
- [Checking changes](#checking-changes)
- [Project structure](#project-structure)
- [Contributing](#contributing)
- [Credits and third-party code](#credits-and-third-party-code)
- [License](#license)
- [Author](#author)

## What's included

| File | Purpose |
|---|---|
| `.zshrc` | Loader: finds the `zsh/` folder next to its real location and sources it |
| `zsh/*.zsh` | The zsh configuration, split by topic and loaded in file-name order (see [zsh layout](#zsh-layout)) |
| `tmux/tmux.conf` | [oh-my-tmux](https://github.com/gpakosz/.tmux), unedited except for the plugin block at its end. Linked as `~/.tmux.conf`. |
| `tmux/tmux.conf.local` | Personal overrides for oh-my-tmux (theme colours, status bar, behaviour). Linked as `~/.tmux.conf.local`. |
| `tmux/plugins/` | Bundled tmux plugins: tpm, tmux-resurrect, tmux-continuum. Linked as `~/.tmux/plugins`. |

## Requirements

**zsh** (`.zshrc` runs these on every start; without them you get errors):

| Requirement | Install |
|---|---|
| [oh-my-zsh](https://ohmyz.sh) in `~/.oh-my-zsh` | see ohmyz.sh |
| [spaceship prompt](https://github.com/spaceship-prompt/spaceship-prompt) as `$ZSH_CUSTOM/themes/spaceship.zsh-theme` | see below |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) in `$ZSH_CUSTOM/plugins/` | see below |
| [Homebrew](https://brew.sh) with `openvpn` | `brew install openvpn` |
| [z](https://github.com/rupa/z) as `~/.z.sh` | see below |
| [RVM](https://rvm.io) (`rvm use default` runs at startup) | see rvm.io |

**Optional.** These are loaded only if present: nvm, `zsh-completions` (Homebrew), shellhistory,
bun, grok and the Docker CLI completions. Individual aliases also expect their own tools
(`gh`, `aws`, `overmind`, `ngrok`, `puma`, `heroku`, `mysql`, `subl`).

## Installation

1. **Clone the repo:**

   ```bash
   git clone https://github.com/cdrrazan/dotfiles.git ~/dotfiles
   ```

2. **Install the zsh add-ons** (after oh-my-zsh):

   ```bash
   git clone https://github.com/spaceship-prompt/spaceship-prompt.git "$ZSH_CUSTOM/themes/spaceship-prompt" --depth=1
   ```

   ```bash
   ln -s "$ZSH_CUSTOM/themes/spaceship-prompt/spaceship.zsh-theme" "$ZSH_CUSTOM/themes/spaceship.zsh-theme"
   ```

   ```bash
   git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
   ```

   ```bash
   curl -o ~/.z.sh https://raw.githubusercontent.com/rupa/z/master/z.sh
   ```

3. **Symlink the files into your home directory** (back up any existing ones first).
   Only `.zshrc` needs a link for zsh: it follows its own symlink to find `zsh/`.

   ```bash
   ln -s ~/dotfiles/.zshrc ~/.zshrc
   ```

   ```bash
   ln -s ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
   ```

   ```bash
   ln -s ~/dotfiles/tmux/tmux.conf.local ~/.tmux.conf.local
   ```

   ```bash
   mkdir -p ~/.tmux && ln -s ~/dotfiles/tmux/plugins ~/.tmux/plugins
   ```

   `~/.tmux` itself stays a normal directory, so tmux-resurrect's session snapshots
   (`~/.tmux/resurrect/`) never land in the repo.

   <details>
   <summary><strong>Upgrading from the old layout</strong> (files at the repo root, <code>~/.tmux</code> linked to the repo)</summary>

   After pulling, the old links point at files that no longer exist. Re-create them:

   ```bash
   ln -sfn ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
   ```

   ```bash
   ln -sfn ~/dotfiles/tmux/tmux.conf.local ~/.tmux.conf.local
   ```

   ```bash
   rm ~/.tmux && mkdir ~/.tmux && ln -s ~/dotfiles/tmux/plugins ~/.tmux/plugins
   ```

   The last command only works if `~/.tmux` is a symlink (the old layout). `rm` refuses
   if it's a real directory. Then reload tmux with `prefix r`.

   </details>

4. **Open a new terminal**, or run `exec zsh`.

> Some aliases are specific to the author's work projects and machines (Recognize app,
> AWS profiles `recognize-<env>`, ngrok subdomains, local MySQL Sandbox). Remove or adapt
> them for your own use.

## zsh layout

`.zshrc` sources every `zsh/*.zsh` file in file-name order. The first five files change
shell state, so their order matters. The rest only define aliases and functions.

| File | Contents |
|---|---|
| `00-nvm.zsh` | nvm, loaded before oh-my-zsh |
| `10-oh-my-zsh.zsh` | oh-my-zsh path, spaceship theme, options, plugins (`git`, `zsh-autosuggestions`) |
| `20-environment.zsh` | PATH and toolchains (Homebrew, Ruby/RVM, Go, Perl, Java, Android, bun), z, completions. Later PATH entries take precedence. |
| `30-installers.zsh` | Blocks added by the grok, Antigravity IDE and Docker Desktop installers |
| `35-completions.zsh` | Runs `compinit` once, after every completion path (`fpath`) change |
| `40-shell.zsh` | Shell shortcuts, `md`, `cr`, `mkalias` |
| `50-git.zsh` | git aliases, `gitco`, `gitup`, `release-pr`, `sync-develop` |
| `60-rails.zsh` | rspec, local Rails servers, Overmind, Heroku, `msql` |
| `70-work.zsh` | Recognize: VPN, AWS helpers, ngrok, app setup, SSL servers |
| `80-linux-legacy.zsh` | Linux-only leftovers from the Ubuntu setup |

**Adding config:** put it in the matching file, or add a new `NN-name.zsh`; it's picked up
automatically. Installers that append to `~/.zshrc` will write into the repo's `.zshrc`
through the symlink, so move those lines into `30-installers.zsh`. To load the files from
another folder, set `ZSH_CONFIG_DIR` before `.zshrc` runs.

## zsh: aliases and functions

<details>
<summary><strong>Navigation and shell</strong></summary>

| Command | Does |
|---|---|
| `hidden` | `ls -al` |
| `c` | `clear` |
| `up` / `home` / `root` | `cd ..` / `cd ~` / `cd /` |
| `md <dir>` | Create a directory (with parents) and `cd` into it |
| `cr <id>` | Resume a Claude Code session: `claude --resume <id>` |
| `mkalias <service> <domain>` | Print a per-service email alias like `1password.k7m3@domain` and copy it to the clipboard |

</details>

<details>
<summary><strong>git</strong></summary>

| Command | Does |
|---|---|
| `gl` | `git pull --prune` |
| `glog` | Coloured one-line graph log |
| `gp` | `git push origin HEAD` |
| `gd` | Coloured `git diff` in `less` |
| `gc` / `gco` / `gb` | `git commit` / `git checkout` / `git branch` |
| `gs` | `git status -sb` |
| `gac "<msg>"` | `git add -A && git commit -m` |
| `gca` | `git log --author=cdrrazan` |
| `gcf` | Files you have committed to (unique list) |
| `gdf` | Directories changed in the last commit |
| `gitco "<msg>"` | Add everything and commit |
| `gitup "<msg>"` | Add everything, commit and push to `master` |
| `release-pr` | Push `develop` and open a `develop → main` release PR whose body groups the commits by Conventional Commit type (needs `gh`) |
| `sync-develop` | After a release merge, fast-forward `develop` to `origin/main` and push |

The oh-my-zsh `git` plugin adds its own aliases on top of these.

</details>

<details>
<summary><strong>Ruby on Rails and servers</strong></summary>

| Command | Does |
|---|---|
| `r` | `bin/rspec --format documentation` |
| `bers` | `bundle exec rspec` |
| `alpha` / `delta` / `foxtrot` / `zulu` | `rails s` on ports 3000 / 3001 / 3002 / 3003 |
| `local_server` / `ngrok_server` | Overmind with `Procfile-local.dev` / `Procfile.dev` |
| `heroku-deploy` | Push to Heroku, migrate and restart |
| `msql` | Connect to the local MySQL Sandbox on port 5724 |

</details>

<details>
<summary><strong>Work-specific (Recognize)</strong></summary>

| Command | Does |
|---|---|
| `recognize_vpn` | Connect with OpenVPN using `client.ovpn` |
| `fire_aws_console <env>` | Set region, select the `recognize-<env>` profile, SSO login, open a console |
| `aws_region` / `aws_profile <env>` / `aws_sso_login <env>` / `aws_console <env>` | The individual steps |
| `dev_recognize` / `test_recognize` | Initialise the app for development / test |
| `planet_data` / `initech_data` / `office_data` | Load demo data sets |
| `recognize_server` / `recognize_alt_server` | Puma over SSL on ports 50000 / 50001 |
| `ngrok4` | ngrok tunnel to port 50000 |

</details>

<details>
<summary><strong>Linux leftovers</strong></summary>

`monitor`, `display-x`, `brightness`, `dellmon` (xrandr) and `fancy` (an AppImage path)
come from the Ubuntu setup and don't work on macOS.

</details>

## tmux

The setup is [oh-my-tmux](https://github.com/gpakosz/.tmux). Change things in
`tmux/tmux.conf.local`, not in `tmux/tmux.conf`.

| Keys | Action |
|---|---|
| `C-b` or `C-a` | Prefix (`C-a` is the GNU Screen-style secondary prefix) |
| `prefix e` | Edit `~/.tmux.conf.local`, then reload |
| `prefix r` | Reload the configuration |
| `prefix C-s` / `prefix C-r` | Save / restore the session (tmux-resurrect) |
| `prefix I` / `prefix U` | Install / update plugins (tpm) |

tmux-continuum saves the session automatically every 15 minutes. Snapshots go to
`~/.tmux/resurrect/`, outside the repo, so session data never ends up in git.

## Checking changes

CI (`.github/workflows/ci.yml`) runs these on every push and pull request. It also loads
the zsh config in a stubbed home directory, and syntax-checks the bundled plugin scripts.
You can run the checks locally:

```bash
for f in .zshrc zsh/*.zsh; do zsh -n "$f"; done
```

```bash
tmux -f /dev/null new-session -d -s check && tmux source-file ~/.tmux.conf && tmux source-file ~/.tmux.conf.local; tmux kill-session -t check
```

## Project structure

```
.
├── .zshrc               # Loader for zsh/
├── zsh/                 # zsh config, one file per topic (00-nvm … 80-linux-legacy)
├── tmux/
│   ├── tmux.conf        # oh-my-tmux (upstream) + plugin block   -> ~/.tmux.conf
│   ├── tmux.conf.local  # Personal tmux overrides                -> ~/.tmux.conf.local
│   └── plugins/         # tpm, resurrect, continuum (MIT)        -> ~/.tmux/plugins
├── .github/             # CI, Dependabot, PR template, CODEOWNERS
├── CHANGELOG.md
├── CLAUDE.md            # Instructions for Claude Code
├── CONTRIBUTING.md
└── LICENSE              # Apache-2.0
```

## Contributing

Fixes and suggestions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for where each
kind of change goes, the checks to run and the commit style.

## Credits and third-party code

| Path | Author | License |
|---|---|---|
| `tmux/tmux.conf` (and the header of `tmux/tmux.conf.local`) | [Gregory Pakosz, oh-my-tmux](https://github.com/gpakosz/.tmux) | WTFPL v2 / MIT |
| `tmux/plugins/tpm` | [Bruno Sutic](https://github.com/tmux-plugins/tpm) | MIT |
| `tmux/plugins/tmux-resurrect` | [Bruno Sutic](https://github.com/tmux-plugins/tmux-resurrect) | MIT |
| `tmux/plugins/tmux-continuum` | [Bruno Sutic](https://github.com/tmux-plugins/tmux-continuum) | MIT |

The i3 window manager config lives in a separate repo: [cdrrazan/i3](https://github.com/cdrrazan/i3).

## License

[Apache License 2.0](LICENSE). The third-party files listed above keep their own licenses.

## Author

**Rajan Bhattarai** ([@cdrrazan](https://github.com/cdrrazan))
