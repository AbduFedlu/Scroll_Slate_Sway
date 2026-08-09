# ┌─────────┐
# │ Aliases │
# └─────────┘

# ── Listing ──
alias ls 'eza -1 --icons=auto'
alias l 'eza -lh --icons=auto'
alias ll 'eza -lha --icons=auto --sort=name --group-directories-first'
alias ld 'eza -lhD --icons=auto'
alias lt 'eza --icons=auto --tree'
alias ltt 'eza --tree --level=2 --long --icons --git'
alias lta 'lt -a'

# ── Navigation ──
alias cd 'z'
alias .. 'cd ..'
alias ... 'cd ../..'

# ── Editors ──
abbr -a c 'code .'


# ── Config files ──
alias bfile 'nvim ~/.bashrc'
alias ffile 'nvim ~/.config/fish/config.fish'

# ── File managers & terminals ──
abbr -a zz yazi
abbr -a open 'thunar .'

# ── Search & history ──
abbr -a h "history | grep "

# ── TTY fonts ──
abbr -a bigfont "setfont ter-132b"
abbr -a regfont "setfont default8x16"

# ── Safety wrappers ──
abbr -a mkdir 'mkdir -p'
abbr -a ping 'ping -c 10'
abbr -a tar "tar -xvf"

# ── System ──
abbr -a pg 'ping -c 10 google.com'
alias last-updated 'grep -i "full system upgrade" /var/log/pacman.log | tail -n 1'
alias pwreset 'faillock --reset --user vyrx'
alias cache 'du -sh /var/cache/pacman/pkg .cache/paru'
alias folders 'du -h --max-depth=1'

# ── Package management ──
alias pp "paru -Slq | sk --multi --preview 'paru -Sii {1}' --preview-window=down:55% | xargs -ro paru -S"
alias cleanup 'sudo pacman -Rns (pacman -Qdtq)'
alias mirrorfix 'sudo reflector --latest 20 --sort rate --save /etc/pacman.d/mirrorlist'
alias cleanc 'sudo pacman -Sc && paru -Sc'

# ── Pacman / Paru shortcuts ──
abbr -a i sudo pacman -S
abbr -a un "pacman -Qq | fzf --multi --preview 'pacman -Qi {1}' | xargs -ro sudo pacman -Rns
" 
abbr -a p paru -S
abbr -a up paru -Syu
abbr -a t topgrade

# ── Shell switching ──
alias tobash "chsh $USER -s /usr/bin/bash && echo 'Log out and log back in for change to take effect.'"
alias tofish "chsh $USER -s /usr/bin/fish && echo 'Log out and log back in for change to take effect.'"

# ── Misc ──
abbr -a chx 'chmod +x'
abbr -a x exit

