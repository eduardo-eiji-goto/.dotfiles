alias tree="tree -a -I '.git|node_modules'"
alias claude="claude --permission-mode plan"

# Git Workspace
alias git-reset="git switch -f main && git branch | grep -vE '^\*|^\s*(main|staging|develop)$' | xargs -r git branch -d"
alias git-reset-preview="git switch -f main && git branch | grep -vE '^\*|^\s*(main|staging|develop)$'"

git-branches() {
  local d b
  for d in */; do
    [ -e "$d/.git" ] || continue
    b=$(git -C "$d" branch --show-current 2>/dev/null)
    [ -z "$b" ] && b="(detached $(git -C "$d" rev-parse --short HEAD 2>/dev/null))"
    printf '%-30s %s\n' "${d%/}" "$b"
  done
}

git-reset-all() {
  local d
  for d in */; do
    [ -e "$d/.git" ] || continue
    echo "== ${d%/}"
    git -C "$d" switch -f main &&
      git -C "$d" pull -p &&
      git -C "$d" branch | grep -vE '^\*|^\s*(main|staging|develop)$' | xargs -r git -C "$d" branch -d
  done
}

if [ -r /usr/lib/git-core/git-sh-prompt ]; then
  . /usr/lib/git-core/git-sh-prompt
  GIT_PS1_SHOWDIRTYSTATE=1 # * alterações não staged, + staged
  # GIT_PS1_SHOWUNTRACKEDFILES=1 # % arquivos não rastreados
  # GIT_PS1_SHOWUPSTREAM=auto    # > commits não enviados, < atrás, <> divergiu, = em dia
  PS1='${debian_chroot:+($debian_chroot)}\[\033[01;36m\]\w\[\033[00m\]\[\e[01;33m\]$(__git_ps1 " (%s)")\[\e[00m\]\n'
fi
