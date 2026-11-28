# Dotfiles
alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Claude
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
