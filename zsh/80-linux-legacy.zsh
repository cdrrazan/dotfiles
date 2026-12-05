# Leftovers from the Linux (Dell/Ubuntu) setup. Most are commented out; the
# active ones (xrandr, AppImage) do nothing useful on macOS.

# System Config
# brightness
# alias 100="brightness 275"

# volume
# alias uvolup='amixer -D pulse sset Master 5%+'
# alias dvoldw='amixer -D pulse sset Master 5%-'

# System Command Alias
#alias update="sudo apt-get -y update"
#alias upgrade="sudo apt-get upgrade"
#alias dist-y="sudo apt-get dist-upgrade"
#alias clean="sudo apt-get autoclean"
#alias remove="sudo apt-get autoremove"
#alias search="sudo apt-cache search"
#alias logout='pkill -u cdrrazan'

# alias full-update="/home/cdrrazan/Documents/Codes/Script/update.sh"
# alias disk-mount="/home/cdrrazan/Documents/Codes/Script/disk.sh"

# Apps
# alias viber='/opt/viber/Viber'
# alias atom='atom.commands.dispatch(atom.views.getView(atom.workspace), 'window:toggle-full-screen')'
# alias retro="~/Downloads/Programs/Misc/Cool-Retro-Term-1.1.1-x86_64.AppImage & disown"

# Custom Program
#alias keep="zsh .~/.gkeep/Keep"
#alias joplin="./.joplin.sh"
#alias slacky="slackadaisical"
#alias trello="/opt/trello/Trello & disown"

# xrandr function
# X11-only (Linux, from the Dell/Ubuntu setup); these do nothing useful on macOS.
alias monitor="xrandr --output HDMI-0 --scale 1.5x1.5"
alias display-x="xrandr --dpi 120"
alias brightness="xrandr --output eDP-1-1 --brightness 0.7"
alias dellmon="xrandr --output HDMI-0 --scale 1.2x1.2"

# Linux-only path (eDEX-UI AppImage on an external drive).
alias fancy='/media/cdrrazan/dev1/Programs/Misc/eDEX-UI.Linux.x86_64.AppImage'
