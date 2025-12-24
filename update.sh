#!/bin/bash

R="$(printf '\033[1;31m')"
G="$(printf '\033[1;32m')"
Y="$(printf '\033[1;33m')"
B="$(printf '\033[1;34m')"
C="$(printf '\033[1;36m')"
W="$(printf '\033[1;37m')" 

CURR_DIR=$(realpath "$(dirname "$BASH_SOURCE")")
UBUNTU_DIR="$PREFIX/var/lib/proot-distro/installed-rootfs/ubuntu"
REPO_URL="https://raw.githubusercontent.com/MersYeon/ubuntumodded/main"
VERSION_FILE="$PREFIX/etc/ubuntumodded-version"
CURRENT_VERSION="3.0.0"

banner() {
	clear
	cat <<- EOF
		${Y}    _  _ ___  _  _ _  _ ___ _  _    _  _ ____ ___  
		${C}    |  | |__] |  | |\ |  |  |  |    |\/| |  | |  \ 
		${G}    |__| |__] |__| | \|  |  |__|    |  | |__| |__/ 

	EOF
	echo -e "${G}     Ubuntu Modded - Update Manager"
	echo -e "${C}          Created by: MersYeon\n"${W}
}

check_installed() {
	if [[ ! -d "$UBUNTU_DIR" ]]; then
		echo -e "\n${R} [${W}!${R}]${Y} Ubuntu is not installed yet!"${W}
		echo -e "${C} Please run ${G}bash setup.sh${C} first.\n"${W}
		exit 1
	fi
}

get_current_version() {
	if [[ -f "$VERSION_FILE" ]]; then
		cat "$VERSION_FILE"
	else
		echo "unknown"
	fi
}

save_version() {
	echo "$1" > "$VERSION_FILE"
}

check_updates() {
	banner
	echo -e "${C} [${W}~${C}]${Y} Checking for updates...\n"${W}
	
	local installed_version=$(get_current_version)
	echo -e "${C} [${W}~${C}]${G} Installed Version: ${Y}$installed_version${W}"
	echo -e "${C} [${W}~${C}]${G} Current Version: ${Y}$CURRENT_VERSION${W}"
	
	if [[ "$installed_version" == "$CURRENT_VERSION" ]]; then
		echo -e "\n${G} [${W}✓${G}]${G} You are running the latest version!${W}\n"
		return 0
	else
		echo -e "\n${Y} [${W}!${Y}]${Y} Update available!${W}\n"
		return 1
	fi
}

update_scripts() {
	banner
	echo -e "${C} [${W}~${C}]${Y} Updating Ubuntu Modded scripts...\n"${W}
	
	local temp_dir=$(mktemp -d)
	cd "$temp_dir"
	
	echo -e "${C} [${W}~${C}]${G} Downloading updates..."${W}
	
	# Download updated scripts
	local files=(
		"setup.sh"
		"remove.sh"
		"update.sh"
		"distro/user.sh"
		"distro/gui.sh"
		"distro/firefox.sh"
	)
	
	local download_success=true
	for file in "${files[@]}"; do
		local dir=$(dirname "$file")
		mkdir -p "$dir"
		
		if curl -fsSL "$REPO_URL/$file" -o "$file" 2>/dev/null; then
			echo -e "${G}   ✓ Downloaded $file${W}"
		else
			echo -e "${R}   ✗ Failed to download $file${W}"
			download_success=false
		fi
	done
	
	if ! $download_success; then
		echo -e "\n${R} [${W}!${R}]${R} Some files failed to download!${W}"
		echo -e "${Y} Please check your internet connection or try again later.\n"${W}
		rm -rf "$temp_dir"
		exit 1
	fi
	
	echo -e "\n${C} [${W}~${C}]${G} Installing updates..."${W}
	
	# Backup current installation
	if [[ -d "$HOME/ubuntumodded-backup" ]]; then
		rm -rf "$HOME/ubuntumodded-backup"
	fi
	
	if [[ -d "$HOME/ubuntumodded" ]]; then
		cp -r "$HOME/ubuntumodded" "$HOME/ubuntumodded-backup"
		echo -e "${G}   ✓ Backup created${W}"
	fi
	
	# Install updates
	mkdir -p "$HOME/ubuntumodded/distro"
	
	for file in "${files[@]}"; do
		cp "$file" "$HOME/ubuntumodded/$file"
		chmod +x "$HOME/ubuntumodded/$file"
	done
	
	# Update the update command in PATH
	cp "$temp_dir/update.sh" "$PREFIX/bin/ubuntu-update"
	chmod +x "$PREFIX/bin/ubuntu-update"
	
	# Save new version
	save_version "$CURRENT_VERSION"
	
	echo -e "\n${G} [${W}✓${G}]${G} Update completed successfully!${W}"
	echo -e "${C} [${W}~${C}]${Y} Backup saved at: ${G}$HOME/ubuntumodded-backup${W}\n"
	
	rm -rf "$temp_dir"
}

update_gui_only() {
	banner
	echo -e "${C} [${W}~${C}]${Y} Updating GUI components in Ubuntu...\n"${W}
	
	if [[ ! -d "$UBUNTU_DIR" ]]; then
		echo -e "${R} [${W}!${R}]${R} Ubuntu is not installed!${W}\n"
		exit 1
	fi
	
	# Get username
	local username=$(proot-distro login ubuntu -- bash -c "getent group sudo | awk -F ':' '{print \$4}' | cut -d ',' -f1" 2>/dev/null)
	
	if [[ -z "$username" ]]; then
		echo -e "${Y} [${W}!${Y}]${Y} No user found. Please create a user first.${W}\n"
		exit 1
	fi
	
	echo -e "${C} [${W}~${C}]${G} Downloading latest gui.sh..."${W}
	
	local temp_file=$(mktemp)
	if curl -fsSL "$REPO_URL/distro/gui.sh" -o "$temp_file"; then
		cp "$temp_file" "$UBUNTU_DIR/home/$username/gui.sh"
		chmod +x "$UBUNTU_DIR/home/$username/gui.sh"
		echo -e "${G}   ✓ GUI script updated${W}"
		echo -e "\n${G} [${W}✓${G}]${G} GUI components updated!${W}"
		echo -e "${C} Run: ${G}ubuntu${C} then ${G}sudo bash gui.sh${C} to apply updates\n${W}"
	else
		echo -e "${R}   ✗ Failed to download gui.sh${W}\n"
		exit 1
	fi
	
	rm -f "$temp_file"
}

show_menu() {
	banner
	
	cat <<- EOF
		${Y} [${W}1${Y}]${C} Check for updates
		${Y} [${W}2${Y}]${C} Update installer scripts (Termux)
		${Y} [${W}3${Y}]${C} Update GUI components (Ubuntu)
		${Y} [${W}4${Y}]${C} Full update (All components)
		${Y} [${W}5${Y}]${C} View changelog
		${Y} [${W}0${Y}]${C} Exit

	EOF
	
	read -n1 -p "${R} [${G}~${R}]${Y} Select an option: ${G}" choice
	echo -e "${W}\n"
	
	case $choice in
		1)
			check_updates
			echo
			read -p "Press Enter to continue..."
			show_menu
			;;
		2)
			check_updates
			if [[ $? -eq 1 ]] || [[ "$1" == "--force" ]]; then
				read -p "Do you want to update? (y/n): " confirm
				if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
					update_scripts
				fi
			fi
			echo
			read -p "Press Enter to continue..."
			show_menu
			;;
		3)
			update_gui_only
			echo
			read -p "Press Enter to continue..."
			show_menu
			;;
		4)
			check_updates
			if [[ $? -eq 1 ]] || [[ "$1" == "--force" ]]; then
				read -p "Do you want to update all components? (y/n): " confirm
				if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
					update_scripts
					update_gui_only
				fi
			fi
			echo
			read -p "Press Enter to continue..."
			show_menu
			;;
		5)
			banner
			if [[ -f "$HOME/ubuntumodded/CHANGELOG.md" ]]; then
				cat "$HOME/ubuntumodded/CHANGELOG.md" | head -50
			else
				echo -e "${Y} Changelog not found locally.${W}"
				echo -e "${C} Visit: https://github.com/MersYeon/ubuntumodded/blob/main/CHANGELOG.md${W}"
			fi
			echo
			read -p "Press Enter to continue..."
			show_menu
			;;
		0)
			echo -e "${G} Goodbye!${W}\n"
			exit 0
			;;
		*)
			echo -e "${R} Invalid option!${W}\n"
			sleep 1
			show_menu
			;;
	esac
}

# Main execution
if [[ "$1" == "--check" ]]; then
	check_updates
	exit $?
elif [[ "$1" == "--update" ]]; then
	check_installed
	update_scripts
elif [[ "$1" == "--gui" ]]; then
	check_installed
	update_gui_only
elif [[ "$1" == "--help" || "$1" == "-h" ]]; then
	banner
	cat <<- EOF
		${C}Usage:${W}
		  ${G}ubuntu-update${C}           - Interactive update menu
		  ${G}ubuntu-update --check${C}   - Check for updates only
		  ${G}ubuntu-update --update${C}  - Update installer scripts
		  ${G}ubuntu-update --gui${C}     - Update GUI components
		  ${G}ubuntu-update --help${C}    - Show this help message

	EOF
else
	check_installed
	show_menu
fi
