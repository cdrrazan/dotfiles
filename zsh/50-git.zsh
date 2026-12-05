# git aliases and helper functions (on top of the oh-my-zsh git plugin).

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
