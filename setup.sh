#!/bin/bash

R="$(printf '\033[1;31m')"
G="$(printf '\033[1;32m')"
Y="$(printf '\033[1;33m')"
B="$(printf '\033[1;34m')"
C="$(printf '\033[1;36m')"
W="$(printf '\033[1;37m')" 

CURR_DIR=$(realpath "$(dirname "$BASH_SOURCE")")
UBUNTU_DIR="$PREFIX/var/lib/proot-distro/installed-rootfs/ubuntu"
VERSION="3.0.0"

banner() {
	clear
	cat <<- EOF
		${Y}    _  _ ___  _  _ _  _ ___ _  _    _  _ ____ ___  
		${C}    |  | |__] |  | |\ |  |  |  |    |\/| |  | |  \ 
		${G}    |__| |__] |__| | \|  |  |__|    |  | |__| |__/ 

	EOF
	echo -e "${G}     A modded GUI version of Ubuntu for Termux"
	echo -e "${C}              Created by: MersYeon\n\n"${W}
}

package() {
	banner
	echo -e "${R} [${W}-${R}]${C} Checking required packages..."${W}
	
	[ ! -d '/data/data/com.termux/files/home/storage' ] && echo -e "${R} [${W}-${R}]${C} Setting up Storage.."${W} && termux-setup-storage

	if [[ $(command -v pulseaudio) && $(command -v proot-distro) ]]; then
		echo -e "\n${R} [${W}-${R}]${G} Packages already installed."${W}
	else
		yes | pkg upgrade
		packs=(pulseaudio proot-distro)
		for x in "${packs[@]}"; do
			type -p "$x" &>/dev/null || {
				echo -e "\n${R} [${W}-${R}]${G} Installing package : ${Y}$x${C}"${W}
				yes | pkg install "$x"
			}
		done
	fi
}

distro() {
	echo -e "\n${R} [${W}-${R}]${C} Checking for Distro..."${W}
	termux-reload-settings
	
	if [[ -d "$UBUNTU_DIR" ]]; then
		echo -e "\n${R} [${W}-${R}]${G} Distro already installed."${W}
		exit 0
	else
		proot-distro install ubuntu
		termux-reload-settings
	fi
	
	if [[ -d "$UBUNTU_DIR" ]]; then
		echo -e "\n${R} [${W}-${R}]${G} Installed Successfully !!"${W}
	else
		echo -e "\n${R} [${W}-${R}]${G} Error Installing Distro !\n"${W}
		exit 0
	fi
}

sound() {
	echo -e "\n${R} [${W}-${R}]${C} Fixing Sound Problem..."${W}
	[ ! -e "$HOME/.sound" ] && touch "$HOME/.sound"
	echo "pacmd load-module module-aaudio-sink" >> "$HOME/.sound"
	echo "pulseaudio --start --exit-idle-time=-1" >> "$HOME/.sound"
	echo "pulseaudio --start --load=\"module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1\" --exit-idle-time=-1" >> "$HOME/.sound"
	chmod +x "$HOME/.sound"
}

setup_vnc() {
	echo -e "\n${R} [${W}-${R}]${C} Setting up VNC..."${W}
	mkdir -p "$HOME/.vnc"
	cat > "$HOME/.vnc/vncstart" <<- EOF
		#!/bin/bash
		export DISPLAY=":1"
		export PULSE_SERVER=127.0.0.1
		vncserver -geometry 1280x720 -name ubuntu -depth 24 -localhost no
	EOF
	
	cat > "$HOME/.vnc/vncstop" <<- EOF
		#!/bin/bash
		vncserver -kill :1
	EOF
	
	chmod +x "$HOME/.vnc/vncstart"
	chmod +x "$HOME/.vnc/vncstop"
	
	cat > "$PREFIX/bin/vncstart" <<- 'EOF'
		#!/bin/bash
		bash ~/.sound
		ubuntu "vncserver -geometry 1280x720 -name ubuntu -depth 24 -localhost no"
	EOF
	
	cat > "$PREFIX/bin/vncstop" <<- 'EOF'
		#!/bin/bash
		ubuntu "vncserver -kill :1"
	EOF
	
	chmod +x "$PREFIX/bin/vncstart"
	chmod +x "$PREFIX/bin/vncstop"
}

permission() {
	if [[ -e "$CURR_DIR/distro/user.sh" ]]; then
		mv -f "$CURR_DIR/distro/user.sh" "$UBUNTU_DIR/root/user.sh"
	else
		echo -e "\n${R} [${W}-${R}]${C} Downloading user.sh..."${W}
		curl -fsSL "https://raw.githubusercontent.com/modded-ubuntu/modded-ubuntu/master/distro/user.sh" -o "$UBUNTU_DIR/root/user.sh"
	fi
	chmod +x $UBUNTU_DIR/root/user.sh

	setup_vnc
	echo "$(getprop persist.sys.timezone)" > $UBUNTU_DIR/etc/timezone
	echo "proot-distro login ubuntu" > $PREFIX/bin/ubuntu
	chmod +x "$PREFIX/bin/ubuntu"
	
	# Install update script
	if [[ -e "$CURR_DIR/update.sh" ]]; then
		cp "$CURR_DIR/update.sh" "$PREFIX/bin/ubuntu-update"
		chmod +x "$PREFIX/bin/ubuntu-update"
		echo "$VERSION" > "$PREFIX/etc/ubuntumodded-version"
		echo -e "\n${R} [${W}-${R}]${G} Update script installed: ${C}ubuntu-update${W}"
	fi
	
	termux-reload-settings

	if [[ -e "$PREFIX/bin/ubuntu" ]]; then
		banner
		cat <<- EOF
			${R} [${W}-${R}]${G} Ubuntu-22.04 (CLI) is now Installed on your Termux
			${R} [${W}-${R}]${G} Restart your Termux to Prevent Some Issues.
			${R} [${W}-${R}]${G} Type ${C}ubuntu${G} to run Ubuntu CLI.
			${R} [${W}-${R}]${G} Type ${C}ubuntu-update${G} to check for updates.
			${R} [${W}-${R}]${G} If you Want to Use UBUNTU in GUI MODE then ,
			${R} [${W}-${R}]${G} Run ${C}ubuntu${G} first & then type ${C}bash user.sh${W}
		EOF
		{ echo; sleep 2; exit 1; }
	else
		echo -e "\n${R} [${W}-${R}]${G} Error Installing Distro !"${W}
		exit 0
	fi
}

# Main execution
package
distro
sound
permission
