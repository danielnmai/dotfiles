# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.

# IMPORTANT: Define zvm hooks BEFORE loading plugins
zvm_before_init() {
  ZVM_INSERT_MODE_CURSOR=$'\e[5 q\e]112\a'
  ZVM_NORMAL_MODE_CURSOR=$'\e[1 q\e]112\a'
}

# Option+Left/Right/Backspace work on words without leaving insert mode
zvm_after_init() {
  bindkey -M viins '^[b' backward-word '^[[1;3D' backward-word
  bindkey -M viins '^[f' forward-word  '^[[1;3C' forward-word
  bindkey -M viins '^[^?' backward-kill-word
}

ZSH_TMUX_AUTOSTART=true
ZSH_TMUX_AUTOCONNECT=false

plugins=(
    git
    tmux
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-npm-scripts-autocomplete
    zsh-vi-mode
    )

source $ZSH/oh-my-zsh.sh

# Increase Node.js memory for TypeScript language server
export NODE_OPTIONS="--max-old-space-size=8192"

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# https://github.com/CareAccessResearch/care-console?tab=readme-ov-file
# Secrets are stored in ~/.secrets (not tracked by git)
[ -f ~/.secrets ] && source ~/.secrets

 # Set up fzf key bindings and fuzzy completion
if command -v fzf &> /dev/null; then
  source <(fzf --zsh)
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Starship prompt
eval "$(starship init zsh)"

export PATH="$HOME/.local/bin:$PATH"

# macOS-specific: Homebrew and libpq
if [[ "$(uname)" == "Darwin" ]] && command -v brew &> /dev/null; then
  export PATH="$(brew --prefix)/opt/libpq/bin:$PATH"
fi

# Dotfiles management alias
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'

# pyenv (Debian only)
if [[ -f /etc/os-release ]] && grep -qi debian /etc/os-release; then
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init -)"
fi

alias tunnel-work="ssh -L 3000:localhost:3000 -L 5432:localhost:5432 daniel.mai@100.122.209.27"
alias tunnel-home="ssh -L 3000:localhost:3000 -L 8000:localhost:8000 -L 5432:localhost:5432 danielmai@100.83.120.45"
tunnel-server() {
  local -a ports=(-L 3000:localhost:3000 -L 8000:localhost:8000 -L 5432:localhost:5432)
  # Skip port forwarding if ports are already bound
  if lsof -iTCP:3000 -sTCP:LISTEN &>/dev/null; then
    ports=()
  fi
  ssh $ports -t daniel@danserver "tmux new-session -A -s ssh-$$"
}
export COLORTERM=truecolor
export XDG_CONFIG_HOME="$HOME/.config"
