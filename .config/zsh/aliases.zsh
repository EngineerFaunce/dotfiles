# For a full list of active aliases, run `alias`.

# quick access to configs
alias zshconfig="$EDITOR $HOME/.zshrc"
alias hxconfig="$EDITOR $HOME/.config/helix/config.toml"
alias wezconfig="$EDITOR $HOME/.config/wezterm/wezterm.lua"

# safer coreutils
alias rm="rm -Iv"
alias mv="mv -i"
alias freec="free -h | bat -l cpuinfo -p"

# quality of life
alias ls="eza -h --color=auto --group-directories-first"
alias la="eza -lah --color=auto --all --git --group-directories-first"
alias lsbc="lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT | bat -l conf -p"
alias cat="bat"
# Because of a name clash in debian based distros
if command -v batcat >/dev/null 2>&1; then
  alias bat="batcat" 
fi

# reload shell
alias shell="exec $SHELL -l"

# touch file, creating any missing parent directories first
tf() { mkdir -p "$(dirname "$1")" && touch "$1" ; }

# Human-readable list of paths in the $PATH envar
showpath() { print -l $path; }
