source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

pyenv init - fish | source

alias dots="$HOME/dotfiles/sync.sh"
alias dots-adopt="$HOME/dotfiles/adopt.sh"

fish_add_path /home/gouto/.spicetify

# Added by Radicle.
export PATH="$PATH:/home/gouto/.radicle/bin"

# opencode
fish_add_path /home/gouto/.opencode/bin
