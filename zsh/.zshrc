
export PATH="$HOME/.local/bin:$PATH"

eval "$(starship init zsh)"

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${ZDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"

#Download zinit, if it's not already installed
if [ ! -d "$ZINIT_HOME" ]; then
	mkdir -p "$(dirname $ZINIT_HOME)"
	git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
# Source/load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add in zsh plugins
zinit ice lucid wait; zinit light zsh-users/zsh-syntax-highlighting
zinit ice lucid wait; zinit light zsh-users/zsh-completions
zinit ice lucid wait; zinit light zsh-users/zsh-autosuggestions
zinit ice lucid wait; zinit light Aloxaf/fzf-tab

#Add in snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
# zinit snippet OMZP::aws
# zinit snippet OMZP::kubectl
# zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Load completions
autoload -U compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi

# History settings
HISTFILE=~/.histfile
HISTSIZE=5000
SAVEHIST=5000
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Key bindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward


zstyle ':completions:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias ls='ls --color'
alias vimage='kitty +kitten icat'
alias fix-mirrors='sudo reflector --latest 15 --protocol https --sort rate --save /etc/pacman.d/mirrorlist'

#Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# Enable Wayland for Firefox
export MOZ_ENABLE_WAYLAND=1

# Set default editor
export EDITOR=nvim

# --- Custom Functions ---

# Δημιουργεί φάκελο και μπαίνει κατευθείαν μέσα
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Things for todo-cli project
alias tdc="java -jar /home/kostaflo/dev/personal/todo-cli/target/todo-cli-1.0-SNAPSHOT-jar-with-dependencies.jar"
_tdc_comp_cache="${HOME}/.cache/tdc_completion.zsh"
_tdc_jar="/home/kostaflo/dev/personal/todo-cli/target/todo-cli-1.0-SNAPSHOT-jar-with-dependencies.jar"
if [[ ! -f "$_tdc_comp_cache" || "$_tdc_jar" -nt "$_tdc_comp_cache" ]]; then
    tdc generate-completion > "$_tdc_comp_cache"
fi
source "$_tdc_comp_cache"

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
