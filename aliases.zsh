# Base flags: group directories first, show Nerd Font icons, use ISO dates
alias ls='eza --icons=auto --group-directories-first'

# Everyday views
alias l='eza -lbF --git --icons=auto --group-directories-first'
alias ll='eza -la --git --icons=auto --group-directories-first --time-style=long-iso'
alias la='eza -a --icons=auto --group-directories-first'

# Git-focused views (shows repo status on subdirectories)
alias lg='eza -la --git --git-repos --icons=auto --group-directories-first'

# Tree views (ignores .git and build artifacts by default)
alias lt='eza --tree --level=2 --icons=auto --group-directories-first -I ".git|node_modules|target|build|.gradle"'
alias lta='eza -la --tree --level=2 --git --icons=auto --group-directories-first -I ".git|node_modules|target|build|.gradle"'

# Reuse ls completions for eza (avoids defining a separate completion function)
compdef eza=ls

# Better cat
alias cat='bat'

# =========================================================
# Night light
# =========================================================

alias night='gammastep -O 2500 &'
alias day='pkill gammastep'

# =========================================================
# Core utilities
# =========================================================

alias grep='grep --color=auto'  # not aliased to rg: its flags differ (e.g. rg -r is --replace)
alias diff='diff --color=auto'
alias df='df -h'

# =========================================================
# Navigation
# =========================================================

alias -- -='cd -'  # -- prevents - being parsed as a flag; cd - jumps to previous directory

lf() { # zsh follow lf navigation
    local tmp dir
    tmp=$(mktemp)
    command lf -last-dir-path="$tmp" "$@"
    if [ -f "$tmp" ]; then
        dir=$(cat "$tmp")
        rm -f "$tmp"
        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
    fi
}

# =========================================================
# Editor
# =========================================================

alias vim='nvim'

# =========================================================
# Git
# =========================================================

alias glog='PAGER="less -F -X" git log'                              # -F quit if one screen, -X no clear on exit
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'
alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# =========================================================
# Video
# =========================================================

alias stream='mpv av://v4l2:/dev/video4 --fullscreen --demuxer-lavf-o=input_format=mjpeg,framerate=30 --profile=low-latency --untimed'
