# .zshrc

### Importantes

[[ -o interactive ]] || return # SEILA

PROMPT='%F{white}[%1~]%#* %f' # PROMPT

HISTFILE=~/.zsh_history # HISTORICO
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt CORRECT

autoload -Uz compinit && compinit # AUTOCOMPLETE com Tab
zstyle ':completion:*' menu select

bindkey '^[[H'  beginning-of-line  # Home
bindkey '^[[1~' beginning-of-line  # Home (alternativo)
bindkey '^[OH'  beginning-of-line  # Home (modo aplicação)

bindkey '^[[F'  end-of-line        # End
bindkey '^[[4~' end-of-line        # End (alternativo)
bindkey '^[OF'  end-of-line        # End (modo aplicação)

bindkey '^[[3~' delete-char        # Delete
bindkey '^[[1;5C' forward-word     # Ctrl + Seta Direita
bindkey '^[[1;5D' backward-word    # Ctrl + Seta Esquerda

source ~/zsh-shift-select/zsh-shift-select.plugin.zsh

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Criado `pipx`
export PATH="$PATH:/home/chris/.local/bin"
# Garantir modo Emacs
bindkey -e

export PATH="$HOME/.cargo/bin:$PATH"

### Semi Importantes

alias poff="sudo poweroff now"
alias ligarinternet='sudo modprobe rtl8xxxu'
alias d='date +"%A, %d/%m/%Y"'

alias monitoron='xrandr --output DisplayPort-0 --mode 1600x900 --rate 60 --right-of HDMI-A-0'
alias monitoroff='xrandr --output DisplayPort-0 --off'

alias ls='ls --color=auto'
alias lss='clear; ls'
alias la="ls -1"
alias al="sl"
alias mirco="sl"
alias cl="clear"
alias szr="source ~/.zshrc" 
alias tc="touch"
alias sb="setxkbmap br"
alias wall='feh --bg-scale' # Botar Wallpaper 
alias record='cd /home/chris/Videos ; ffmpeg -f x11grab -video_size 1440x900 -framerate 24 -i :0.0 -c:v libx264 -preset ultrafast "/home/chris/Videos/video_$(date +%Y%m%d_%H%M%S).mp4"'
alias tclock='tty-clock'
alias setvolume="wpctl set-volume @DEFAULT_AUDIO_SINK@"

alias st15='st -f "Dejavu Sans Mono:pixelsize=15"' # Terminal
alias st21='st -f "Dejavu Sans Mono:pixelsize=21"'
alias stsanshelp='cat ~/.config/stsanshelp'
alias yaz="st -f 'Dejavu Sans Mono:pixelsize=15' -g 110x32 -e yazi"


alias cleartrash='rm -rf ~/.local/share/Trash/files/* ; rm -rf ~/.local/share/Trash/info/*'
alias showtrash='ls ~/.local/share/Trash/files/ ; ls ~/.local/share/Trash/info/' 

### Normais 

alias cam="mpv av://v4l2:/dev/video0 --demuxer-lavf-o=input_format=mjpeg --profile=low-latency --untimed --title='Webcam Preview'"
alias cimagem='chafa'
alias openpdf='zathura'

pdfcenter() { # coisa de PDF no terminal
  pdftotext "$1" - | fold -s -w 80 | sed 's/^/                                                 /' | less
}

pdfterm() {
  pdftotext "$1" - | less
}

alias fspotify='flatpak run com.spotify.Client'
alias wtf='netbsd-wtf'
alias lj='luajit'
alias mc='micro'

