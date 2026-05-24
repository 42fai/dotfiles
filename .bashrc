# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac


# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi
export OLLAMA_MODELS=/data/models/ollama

source ~/.docker_aliases
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Auto-Warpify
[[ "$-" == *i* ]] && printf 'P$f{"hook": "SourcedRcFileForWarp", "value": { "shell": "bash", "uname": "Linux" }}�' 

export NVM_DIR="$HOME/dev/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="$HOME/bin:$PATH"
export PATH="$PATH:$HOME/bin"

# export OLLAMA_API_KEY moved to secrets
export OLLAMA_MODEL="minimax-m2.5:cloud"
eval "$(uv generate-shell-completion bash)"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH=$HOME/.npm-global/bin:$PATH
. "$HOME/.cargo/env"
# export GEMINI_API_KEY moved to secrets
# ============================================

# Workspace directories
export WORKSPACE_ROOT="/home/faisal-fahad"
export PROJECTS_DIR="$WORKSPACE_ROOT/projects"
export DEVICE_REPO="$WORKSPACE_ROOT/device-repo"

# Add workspace bin to PATH
export PATH="$WORKSPACE_ROOT/bin:$PATH"
export PATH="$WORKSPACE_ROOT/.local/bin:$PATH"

# Node/NPM global configuration
export NPM_CONFIG_PREFIX="$HOME/.npm-global"
export PATH="$HOME/.npm-global/bin:$PATH"

# Python/UV configuration
export UV_CACHE_DIR="$HOME/.cache/uv"
export PIP_CACHE_DIR="$HOME/.cache/pip"

# Docker configuration
export DOCKER_BUILDKIT=1
export COMPOSE_DOCKER_CLI_BUILD=1

# Common aliases for workspace
alias projects='cd "$PROJECTS_DIR"'
alias dev='cd "$PROJECTS_DIR/ToolHunt.ai"'
alias ai-lab='cd "$DEVICE_REPO/ai-lab"'
alias projects='cd "$PROJECTS_DIR"'

# Git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline'

# Utility aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'

# Quick project navigation
alias toolhunt='cd "$PROJECTS_DIR/ToolHunt.ai"'
alias calc='cd "$PROJECTS_DIR/scientific-calculator"'
alias servercontrol='cd "$PROJECTS_DIR/ServerControlPro"'

# Load workspace-specific agents config if exists
if [ -f "$WORKSPACE_ROOT/AGENTS.md" ]; then
    export AGENTS_CONFIG="$WORKSPACE_ROOT/AGENTS.md"
fi

# Ensure local bin paths exist
mkdir -p "$HOME/.local/bin" "$HOME/.npm-global/bin" "$HOME/.cache/uv" "$HOME/.cache/pip" 2>/dev/null

# ============================================
# END ADMIN PROFILE
# ============================================


# opencode
export PATH=/home/faisal-fahad/.opencode/bin:$PATH

# ashlr-stack PATH
export PATH="/home/faisal-fahad/.ashlr/bin:$PATH"



# Fastfetch for Warp
if [[ $- == *i* ]]; then
fi

# Run fastfetch once on first prompt

# --- Warp Customization Start ---
_warp_fastfetch() {
  # Only run if we are in Warp and haven't run in this block
  if [[ "$TERM_PROGRAM" == "WarpTerminal" ]]; then
    # Slight sleep ensures Warp's UI has finished its initial clear/bootstrap
    (sleep 0.1 && fastfetch) & disown
  fi
}

# Add to Bash
if [ -n "$BASH_VERSION" ]; then
    # Use a variable to ensure it only runs ONCE per session
    if [[ -z "$FASTFETCH_RUN" ]]; then
        export FASTFETCH_RUN=1
        _warp_fastfetch
    fi
fi

# Add to Zsh
if [ -n "$ZSH_VERSION" ]; then
    if [[ -z "$FASTFETCH_RUN" ]]; then
        export FASTFETCH_RUN=1
        _warp_fastfetch
    fi
fi
# --- Warp Customization End ---
# Warp Aliases
alias wf='fastfetch'
alias warp-reload='source ~/.bashrc'

# Load private API keys from .env.secrets
if [ -f "$HOME/.env.secrets" ]; then
    . "$HOME/.env.secrets"
fi


# Add local bin to PATH if not already present
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

