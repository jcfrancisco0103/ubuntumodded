#!/bin/bash

R="$(printf '\033[1;31m')"
G="$(printf '\033[1;32m')"
Y="$(printf '\033[1;33m')"
B="$(printf '\033[1;34m')"
C="$(printf '\033[1;36m')"
W="$(printf '\033[1;37m')"

banner() {
    clear
    printf "\033[33m    _  _ ___  _  _ _  _ ___ _  _    _  _ ____ ___  \033[0m\n"
    printf "\033[36m    |  | |__] |  | |\ |  |  |  |    |\/| |  | |  \ \033[0m\n"
    printf "\033[32m    |__| |__] |__| | \|  |  |__|    |  | |__| |__/ \033[0m\n"
    printf "\033[0m\n"
    printf "     \033[32mA modded gui version of ubuntu for Termux\033[0m\n"
    printf "     \033[36mCreated by: MersYeon\033[0m\n"
    printf "\033[0m\n"
}

banner

read -p $' \e[1;31m[\e[0m\e[1;77m~\e[0m\e[1;31m]\e[0m\e[1;92m Are you sure want to remove Ubuntu? (y/n) : \e[0m' ans

if [[ "$ans" == "y" || "$ans" == "Y" ]]; then
    echo -e "\n${R} [${W}-${R}]${C} Removing Ubuntu..."${W}
    
    # Stop VNC server if running
    if [[ -e "$PREFIX/bin/vncstop" ]]; then
        bash "$PREFIX/bin/vncstop" 2>/dev/null
    fi
    
    # Remove proot-distro ubuntu installation
    proot-distro remove ubuntu 2>/dev/null
    
    # Remove scripts
    rm -f "$PREFIX/bin/ubuntu" 2>/dev/null
    rm -f "$PREFIX/bin/vncstart" 2>/dev/null
    rm -f "$PREFIX/bin/vncstop" 2>/dev/null
    rm -f "$HOME/.sound" 2>/dev/null
    rm -rf "$HOME/.vnc" 2>/dev/null
    
    echo -e "\n${R} [${W}-${R}]${G} Ubuntu has been removed successfully!"${W}
    echo -e "${R} [${W}-${R}]${Y} You may need to restart Termux."${W}
else
    echo -e "\n${R} [${W}-${R}]${Y} Aborted!"${W}
fi

echo
