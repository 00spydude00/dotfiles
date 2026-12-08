if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -U fish_greeting
set -U fish_user_paths $fish_user_paths ~/.config/emacs/bin
set -U fish_user_paths $fish_user_paths ~/.dotnet/tools
alias e='emacsclient -c -a "emacs"'
alias intlkeys='setxkbmap us -variant intl'
alias uskeys='setxkbmap us'
# alias ls='ls -a'
alias ninit='nvim ~/.config/nvim/'
alias n='nvim ~/notes/Everything\ \(again\)/'
alias nh='nvim ~/notes/Everything\ \(again\)/Rough\ Notes/Atomic\ Habits\ by\ James\ Clear.md'
alias np='cd ~/Projects/TSAnew/ && nvim .'
# fastfetch -l ~/buh.txt
# poshyness
# oh-my-posh init fish --config "~/Downloads/catppuccin.omp.json" | source

# Hermes Agent command
fish_add_path "$HOME/.local/bin"
