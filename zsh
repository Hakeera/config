# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="" # o prompt é do starship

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
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS

export EDITOR=nvim
export VISUAL=nvim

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
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"

# BASIC TERMINAL
alias c="clear"
# GIT
alias gpush="git push origin main"
# DOCKER 
alias dpu="docker compose up -d"
alias dpd="docker compose down"
# SSH 
alias awssh='ssh -i ~/.ssh/id_ed25519_aws ubuntu@18.228.137.159'
alias killssh='pkill -f "ssh.*5433"'

# FERRAMENTAS
if command -v eza >/dev/null; then
  # Fora de um terminal o eza espera dados na entrada e trava; ali vale o ls comum
  unalias ls 2>/dev/null
  function ls {
    if [[ -t 0 && -t 1 ]]; then eza --icons=auto --group-directories-first "$@"
    else command ls "$@"; fi
  }
  alias ll="eza -l --git --icons=auto --group-directories-first --time-style=long-iso"
  alias la="ll -a"
  alias lt="eza --tree --level=2 --icons=auto --group-directories-first"
fi
export BAT_THEME=ansi
command -v batcat >/dev/null && alias bat="batcat" cat="batcat --paging=never --style=plain"
export FZF_DEFAULT_OPTS="--height=45% --layout=reverse --border=rounded \
  --color=bg+:#1b1c1f,fg:#d8dade,fg+:#f5f6f7,hl:#8fa3bf,hl+:#8fa3bf,border:#2a2c30 \
  --color=prompt:#8fa3bf,pointer:#8fa3bf,marker:#cdb27c,info:#6c7078,header:#6c7078"
# Ctrl+R histórico, Ctrl+T arquivos, Alt+C pastas; "z pasta" pula para uma já visitada
command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v starship >/dev/null && eval "$(starship init zsh)"

# Resumo do sistema ao abrir cada janela do kitty (só uma vez por janela)
if [[ -t 1 && -n $KITTY_WINDOW_ID && $FETCH_SHOWN != $KITTY_PID-$KITTY_WINDOW_ID ]] &&
  command -v fastfetch >/dev/null; then
  export FETCH_SHOWN=$KITTY_PID-$KITTY_WINDOW_ID
  # sem o dragão quando a janela é estreita
  if (( COLUMNS >= 90 )); then fastfetch; else fastfetch --logo none; fi
fi

# Sugestões do histórico e destaque de sintaxe (o highlighting deve ser o último)
for f in zsh-autosuggestions zsh-syntax-highlighting; do
  [[ -r /usr/share/$f/$f.zsh ]] && source /usr/share/$f/$f.zsh
done
unset f
