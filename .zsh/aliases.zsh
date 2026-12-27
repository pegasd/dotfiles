###
#  .zsh/aliases -- ZSH Aliases
##
# zsh(1), zshmisc(1)
###

# Global aliases
alias -g TN='> /dev/null 2>&1'
alias -g TNB='> /dev/null 2>&1 &'
alias -g ETN='2> /dev/null'
alias -g A='| awk'
alias -g T='| tail -n 15'
alias -g G='| egrep'
alias -g H='| head -n 15'
alias -g L='| less'

# Aliases
if ls --color 2> /dev/null 1>&2; then
  LS='ls --color -F'
else
  LS='ls -G -F'
fi

alias ls="${LS}"
alias l="${LS} -l"
alias la="${LS} -A"
alias l1="${LS} -1"
alias ll="${LS} -la"

alias g='git'
alias v='vim'
alias sv='sudo --preserve-env vim'

# Ruby
alias rk='time bundle exec rake'
alias be='time bundle exec'
alias bin='bundle install --path ~/.bundle'

# Puppet
p_bin='time sudo puppet'
p_run="${p_bin} agent --test"
alias pat="${p_run}"
alias patenv="${p_run} --environment $*"
alias patn="${p_run} --noop"
alias pfb="${p_bin} filebucket --local"
#alias patnoop="${p_run} --enable && ${p_run} --noop && ${p_run} --disable"

# Ansible
alias anplay='time PYTHONWARNINGS="${PYTHONWARNINGS:+${PYTHONWARNINGS},}ignore:DSA is deprecated:Warning:ansible._internal._ssh._ssh_agent" ansible-playbook --diff'

# Update dotfiles
updotfiles()
{
  local -a excludes=(--exclude=.git --exclude=LICENSE '--exclude=*.md')
  git -C ~/.dotfiles pull --ff-only || return 1
  if [[ -f /etc/steamos-release ]]; then
    (cd ~/.dotfiles && rsync -rR .zshrc .zsh .vimrc .vim .config/fastfetch/config.jsonc ~/) || return 1
  else
    rsync -r "${excludes[@]}" ~/.dotfiles/ ~/ || return 1
  fi

  if [ -d ~/.private-dotfiles ]
  then
    git -C ~/.private-dotfiles pull --ff-only || return 1
    rsync -r "${excludes[@]}" ~/.private-dotfiles/ ~/ || return 1
  fi

  source ~/.zshrc
}

# OS-specific aliases
case $(uname) in
  Darwin)
    alias rmjunk='find . -name .DS_Store -delete 2> /dev/null'
    alias sgrep='sudo ggrep -RE --color=always'
    alias rgrep='ggrep -RE --color=always'
    alias pbud='/usr/libexec/PlistBuddy'
    alias xee='open -a xee³'
    alias brewup='brew upgrade --greedy'
  ;;
  FreeBSD)
    alias sgrep='sudo grep -RE --color=always'
    alias rgrep='grep -RE --color=always'
  ;;
  Linux)
    alias sgrep='sudo grep -RE --color=always'
    alias rgrep='grep -RE --color=always'
  ;;
esac
