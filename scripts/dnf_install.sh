#!/usr/bin/env bash

set -e

package=(

alacritty
bmon
btop
calcurse
fd
flameshot
fzf
git
gnome-extensions-app
gnome-shell-extension-appindicator
gnome-tweaks
htop
iftop
iotop
iperf3
iptraf-ng
jetbrains-mono-fonts-all
lm_sensors
lsd
mpv
ncdu
neovim
net-tools
nethogs
nmap
nmtui
nnn
nvtop
p7zip
papirus-icon-theme
rsync
script
stow
syncthing
thunderbird
tmux
transmission
trash-cli
whois
wiremix
wireshark

)

sudo dnf update --refresh
sudo dnf install ${package[*]}

#sudo dnf install \
#https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
#https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
#
#sudo dnf swap ffmpeg-free ffmpeg --allowerasing
