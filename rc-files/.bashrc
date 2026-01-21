PATH=$PATH:$HOME/bin
PATH=$PATH:$HOME/.local/bin
PATH=$PATH:$HOME/.cargo/bin

PS1='\W \$ '

# Git aliases
alias ga='git add -A'
alias gco='git commit -m'
alias gs='git status'
alias gp='git pull --recurse-submodules'
alias gc='git checkout'
alias gb='git branch'
alias gcb='git checkout -b'
alias gd='git difftool -d'
alias gdm='git diff -d $(git-main-branch)... &'
alias gla="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative --branches --all"
alias gl="git log --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"
alias gcm='git checkout $(git-main-branch)'
alias grm='git rebase $(git-main-branch)'
alias grc='git rebase --continue'
alias grs='git rebase -i $(git merge-base $(git-main-branch) HEAD)'
alias gcp='git checkout @{-1}'
alias gmp='git merge @{-1}'
alias grpo='git remote prune origin'
alias gpo='[[ $(git rev-parse --abbrev-ref HEAD) != "$(git-main-branch)" ]] && git push origin -u $(git rev-parse --abbrev-ref HEAD) || (echo "Cant push $(git-main-branch)" && exit 1)'
alias gwa='function _gwa() { git branch "$1" && git worktree add "../$1" "$1"; }; _gwa'
alias gwr='function _gwr() { git worktree remove "$1" && git branch -d "$1"; }; _gwr'

function git-main-branch() {
  git show-ref --verify --quiet refs/heads/main && echo 'main'
  git show-ref --verify --quiet refs/heads/master && echo 'master'
}

alias dc='docker-compose'
alias d='docker'
alias bashrc='vim ~/.bashrc; source ~/.bashrc'
alias j='just'
