# Shared zsh config for every machine (macOS and Arch Linux).
#
# ~/.zshenv on each machine sets ZDOTDIR=$HOME/.config/zsh, so zsh reads
# .zshenv, .zprofile and this file from the dotfiles repo. Anything that only
# exists on some machines is guarded: macOS-only settings sit in the
# `$OSTYPE == darwin*` block below, and optional tools load only when present.

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"
export PATH="$HOME/.dotnet:$PATH"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Neovim managed by bob goes first, ahead of any Homebrew or distro nvim.
[[ -d $HOME/.local/share/bob/nvim-bin ]] && export PATH="$HOME/.local/share/bob/nvim-bin:$PATH"

# Path to your Oh My Zsh installation.
ZSH_TMUX_FIXTERM=false
export ZSH="$HOME/.config/zsh/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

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
ZSH_CUSTOM=$HOME/.config/zsh/custom

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# kubectl only adds its aliases and completion where kubectl is installed.
plugins=(git fzf-tab zsh-autosuggestions fast-syntax-highlighting zsh-vi-mode tmux kubectl)

source $ZSH/oh-my-zsh.sh

# History configuration (override oh-my-zsh defaults)
# Set HISTFILE explicitly: macOS's /etc/zshrc defaults it to $ZDOTDIR/.zsh_history,
# which would move history into the dotfiles repo.
HISTFILE=$HOME/.zsh_history
HISTSIZE=500000
SAVEHIST=500000

# User configuration

export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Always use nvim
export EDITOR='nvim'
export VISUAL='nvim'
export MANPAGER='nvim +Man!'

# Make sure 24-bit color is on
export COLORTERM=truecolor
# Draw line-drawing characters as UTF-8 (fixes weechat borders)
export NCURSES_NO_UTF8_ACS=1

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

# oh-my-posh
eval "$(oh-my-posh init zsh --config $HOME/.config/oh-my-posh/config.toml)"


# OMP zsh-vi-mode integration
_omp_redraw-prompt() {
  local precmd
  for precmd in "${precmd_functions[@]}"; do
    "$precmd"
  done

  zle .reset-prompt
}

export POSH_VI_MODE="INSERT"

function zvm_after_select_vi_mode() {
  case $ZVM_MODE in
  $ZVM_MODE_NORMAL)
    POSH_VI_MODE="NORMAL"
    ;;
  $ZVM_MODE_INSERT)
    POSH_VI_MODE="INSERT"
    ;;
  $ZVM_MODE_VISUAL)
    POSH_VI_MODE="VISUAL"
    ;;
  $ZVM_MODE_VISUAL_LINE)
    POSH_VI_MODE="V-LINE"
    ;;
  $ZVM_MODE_REPLACE)
    POSH_VI_MODE="REPLACE"
    ;;
  esac
  _omp_redraw-prompt
}

# This stops the shell from accepting empty lines
function _setup_zsh_enter_binding() {
  function accept-line-or-not {
    if [[ -z "$BUFFER" ]]; then
      return 0
    else
      zle accept-line
      zvm_enter_insert_mode  # Reset zsh-vi-mode state after accepting line
    fi
  }
  zle -N accept-line-or-not
  zvm_bindkey viins "^M" accept-line-or-not
  zvm_bindkey vicmd "^M" accept-line-or-not
}

# Make sure this runs after all plugins are loaded
autoload -U add-zsh-hook
add-zsh-hook precmd _setup_zsh_enter_binding

# Beautify ls
# oh-my-zsh aliases ls to 'ls --color=tty', which would feed eza an invalid --color value
unalias ls 2>/dev/null
func ls() {
    if [[ ! (( $#commands[eza] )) ]]
    then
        /bin/ls $@
    elif [[ $1 == "size" ]]
    then
        ls-bysize --icons=auto ${@:2}
    elif [[ $1 == "atime" ]]
    then
        ls-byatime --icons=auto ${@:2}
    elif [[ $1 == "mtime" ]]
    then
        ls-bymtime --icons=auto ${@:2}
    elif [[ $1 == "ctime" ]]
    then
        ls-byctime --icons=auto ${@:2}
    else
        eza -h --group-directories-first --icons=auto -g $@ --git --color always
    fi
}

func ls-bysize() {
    eza -h --group-directories-first -g $@ -l --git -s size --color always
}

func ls-byatime() {
    eza -h --group-directories-first -g $@ -l --git -s accessed --color always --accessed
}

func ls-bymtime() {
    eza -h --group-directories-first -g $@ -l --git -s accessed --color always --modified
}

func ls-byctime() {
    eza -h --group-directories-first -g $@ -l --git -s accessed --color always --created
}

func grep1() {
    awk -v pattern="${1:?pattern is empty}" 'NR==1 || $0~pattern' "${2:-/dev/stdin}";
}

func argtest() {
    echo "${@:2}"
}

# fzf key bindings (Ctrl-R history, Ctrl-T files, Alt-C cd). zsh-vi-mode resets
# key bindings when it initializes on the first prompt, so load them after that.
if (( $+commands[fzf] )); then
  zvm_after_init_commands+=('eval "$(fzf --zsh)"')
fi

# Optional tools: each loads only on machines where it is installed.
for f in $HOME/google-cloud-sdk/{path,completion}.zsh.inc; do
  [[ -r $f ]] && source $f
done
unset f

export NVM_DIR="$HOME/.nvm"
[[ -s $NVM_DIR/nvm.sh ]] && source $NVM_DIR/nvm.sh
[[ -s $NVM_DIR/bash_completion ]] && source $NVM_DIR/bash_completion

export SDKMAN_DIR="$HOME/.sdkman"
[[ -s $SDKMAN_DIR/bin/sdkman-init.sh ]] && source $SDKMAN_DIR/bin/sdkman-init.sh

# macOS only
if [[ $OSTYPE == darwin* ]]; then
  export LANG=en_US.UTF-8
  # Let programs built against Homebrew libraries find them at runtime
  export DYLD_LIBRARY_PATH="/opt/homebrew/lib${DYLD_LIBRARY_PATH:+:$DYLD_LIBRARY_PATH}"
  # Lua 5.1 module paths (LuaJIT, as used by neovim)
  (( $+commands[luarocks] )) && eval "$(luarocks --lua-version 5.1 path)"
  alias vlc='/Applications/VLC.app/Contents/MacOS/VLC'
fi


# 1Password CLI: keep the standalone session alive across the 30-min idle timeout.
#
# Standalone `op` mints an OP_SESSION_<uuid> token with a fixed 30-minute idle
# expiry. Once it expires server-side, the env var still holds the dead token,
# so bare `op` re-auths inline for one command only and never refreshes the var
# -> a password prompt on every command. This wrapper re-signs through
# `eval $(op signin)` when the session is dead, installing a fresh token back
# into the live shell (zsh functions don't fork, so the eval persists). The
# `op whoami` guard fails without prompting on an expired token, so it detects
# expiry cleanly. Bounds: 30-min idle is not configurable in standalone mode.
# The session is also saved to op-session, mode 600, so every shell and script
# shares one sign-in per idle window. On Linux it lives in $XDG_RUNTIME_DIR, a
# tmpfs cleared at logout and reboot; macOS has no XDG_RUNTIME_DIR, so it uses
# the per-user $TMPDIR instead. If neither is set, nothing is cached.
# ~/.local/bin/mailsync reads the same file.
op() {
  local dir=${XDG_RUNTIME_DIR:-$TMPDIR}
  local f=${dir:+${dir%/}/op-session}
  [[ -n $f && -r $f ]] && eval "$(<$f)"
  if ! command op whoami >/dev/null 2>&1; then
    local out
    out="$(command op signin --account my)" || return
    eval "$out"
    [[ -n $f ]] && ( umask 077; print -r -- "$out" > "$f" )
  fi
  command op "$@"
}

# bun completions
[[ -s $HOME/.bun/_bun ]] && source $HOME/.bun/_bun

# Minimal "Freehand-style" Claude Code: own short prompt, Bash only, no MCP
# servers, no user-level plugins/hooks/skills. Works with the subscription login.
claude-freehand() {
  command claude \
    --system-prompt "$(<"$HOME/.config/claude-freehand/prompt.md")" \
    --tools Bash \
    --strict-mcp-config \
    --setting-sources project \
    --disable-slash-commands \
    "$@"
}
