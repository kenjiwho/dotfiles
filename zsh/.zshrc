# Path to your Oh My Zsh installation.
export ZSH="/usr/share/oh-my-zsh"

# Set name zsh theme
ZSH_THEME="robbyrussell"

# red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# zsh plugins
plugins=(
)

source $ZSH/oh-my-zsh.sh

(cat ~/.cache/wallust/sequences &)

# # start uwsm selector automatically to quickly start graphical session
# if [[ $TMUX = "" ]] && [[ $(grep -i Microsoft /proc/version) = "" ]] && uwsm check may-start -q && uwsm select; then
#     exec systemd-cat -t uwsm_start uwsm start default
# fi

# print system information if not in tmux
if [[ $TMUX = "" ]]; then
    fastfetch
fi

# set aliases
alias update-package-list="pacman -Qqne > $HOME/mhome/dev/bash/install_scripts/cachyos/packages/pacman;\
    pacman -Qqme > $HOME/mhome/dev/bash/install_scripts/cachyos/packages/aur"
alias chafa="TERM=foot chafa"
alias pcp="pcopy copy"
alias ppaste="pcopy paste"

# make cd command to go to mhome
cd(){ builtin cd "${1-$HOME/mhome}" "${@:2}"; }
# if the current directory is home on terminal startup, go to mhome
if [[ "$PWD" == "$HOME" ]];
then
    cd
fi

# initialize cargo
. "$HOME/.cargo/env"

autoload -U compinit; compinit

# fzf functionality
source <(fzf --zsh)

# uv completion
source <(uv generate-shell-completion zsh)

# disable exit using ctrl-D
set -o ignoreeof

# add things to PATH
export PATH="/home/konji/.bun/bin:$PATH" # bun cli

# aurscanner integration
source /usr/share/aur-scan/integration.zsh

# pnpm
export PNPM_HOME="/home/konji/.local/share/pnpm"
case ":$PATH:" in
    *":$PNPM_HOME:"*) ;;
    *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

PROG=pcopy source ~/.config/pcopy/autocomplete_zsh
PROG=pcp source ~/.config/pcopy/autocomplete_zsh
PROG=ppaste source ~/.config/pcopy/autocomplete_zsh

# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
[[ ! -r '/home/konji/.opam/opam-init/init.zsh' ]] || source '/home/konji/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null; true
# END opam configuration

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
