# Ubuntu Modded - GUI Ubuntu for Termux

<p align="center">
  <img src="https://img.shields.io/badge/Ubuntu-22.04-orange?style=flat-square&logo=ubuntu">
  <img src="https://img.shields.io/badge/Platform-Termux-blue?style=flat-square">
  <img src="https://img.shields.io/badge/Desktop-XFCE4-lightblue?style=flat-square">
  <img src="https://img.shields.io/badge/VNC-TigerVNC-green?style=flat-square">
</p>

<p align="center"><b>Run Ubuntu GUI on your Termux with many features!</b></p>

---

## 🌟 Features

### Core Features
- ✨ **Full Ubuntu 22.04 LTS** - Complete Linux distribution in Termux
- 🖥️ **XFCE4 Desktop Environment** - Lightweight and feature-rich GUI
- 🔊 **Fixed Audio Output** - Working PulseAudio sound system
- 📱 **VNC Remote Desktop** - Access GUI via VNC Viewer
- 💾 **Lightweight** - Requires at least 4GB storage

### Pre-installed Software
- 🌐 **Web Browsers**
  - Mozilla Firefox (Default)
  - Chromium Browser
  
- 💻 **IDEs & Editors**
  - Sublime Text Editor (Recommended for ARM64)
  - Visual Studio Code (Works best on ARM64, buggy on ARM)
  
- 🎵 **Media Players**
  - MPV Media Player (Recommended)
  - VLC Media Player
  
### Additional Features
- 🇧🇩 **Bangla Fonts Support** - Full Bengali language support
- 🎨 **Beautiful Themes** - Pre-configured with custom themes and icons
- 👤 **User-Friendly** - Easy for beginners to set up and use
- 🔄 **Always Updated** - Regular updates and improvements

---

## 📋 Requirements

- **Android Device** (ARM/ARM64/x86/x86_64)
- **Termux App** from F-Droid (Not Google Play version)
- **At least 4GB free storage**
- **VNC Viewer App** (Available on Google Play Store)
- **Stable Internet Connection**

---

## 🚀 Installation

### Step 1: Install Termux
Download and install Termux from [F-Droid](https://f-droid.org/repo/com.termux_118.apk)

> ⚠️ **Important:** Do NOT use the Google Play Store version!

### Step 2: Update Termux & Install Required Packages
```bash
yes | pkg update && pkg upgrade
pkg install git wget -y
```

### Step 3: Clone Repository
```bash
git clone --depth=1 https://github.com/modded-ubuntu/modded-ubuntu.git
cd modded-ubuntu
```

### Step 4: Run Setup Script
```bash
bash setup.sh
```

### Step 5: Restart Termux
Close and reopen Termux completely.

### Step 6: Create User Account
```bash
ubuntu
bash user.sh
```

Follow the prompts:
- Enter your username (must be lowercase, no spaces)
- Enter your password

### Step 7: Restart Termux Again
Close and reopen Termux.

### Step 8: Install GUI Components
```bash
ubuntu
sudo bash gui.sh
```

During installation, you'll be able to choose:
- **Browser**: Firefox, Chromium, or both
- **IDE**: Sublime Text, VS Code, both, or skip
- **Media Player**: MPV, VLC, both, or skip

> 📝 **Note:** Make sure to remember your VNC password when prompted!

---

## 🎮 Usage

### Starting Ubuntu CLI
```bash
ubuntu
```

### Starting VNC Server
```bash
vncstart
```

### Stopping VNC Server
```bash
vncstop
```

### Checking for Updates
```bash
ubuntu-update
```

The update manager allows you to:
- Check for new versions
- Update installer scripts without reinstalling
- Update GUI components separately
- View changelog

### Connecting via VNC Viewer

1. Install **VNC Viewer** app from Google Play Store
2. Open VNC Viewer and click the **+** button
3. Enter:
   - **Address:** `localhost:1`
   - **Name:** Any name you like (e.g., "Ubuntu")
4. Set **Picture Quality** to **High** for better quality
5. Click **Connect**
6. Enter the VNC password you set during installation
7. Enjoy your Ubuntu desktop! 🎉

---

## 🔄 Updating

### Update Manager
Ubuntu Modded includes a built-in update system that lets you update without reinstalling:

```bash
ubuntu-update
```

#### Update Options:
- **Check for updates** - See if new version is available
- **Update installer scripts** - Update Termux-side scripts
- **Update GUI components** - Update Ubuntu GUI tools
- **Full update** - Update everything at once
- **View changelog** - See what's new

#### Command-line Usage:
```bash
ubuntu-update --check     # Check for updates only
ubuntu-update --update    # Update installer scripts
ubuntu-update --gui       # Update GUI components
ubuntu-update --help      # Show help
```

> 💡 **Tip:** The updater creates automatic backups before updating, so you can always revert if needed!

---

## 🛠️ Customization

The installation comes with pre-configured themes and settings. You can customize:

- **Themes** - Located in `/usr/share/themes/`
- **Icons** - Located in `/usr/share/icons/`
- **Wallpapers** - Located in `/usr/share/backgrounds/xfce/`
- **XFCE Settings** - Use XFCE settings manager in the GUI

---

## 📦 Additional Software Installation

You can install any Ubuntu package using apt:

```bash
ubuntu
sudo apt update
sudo apt install <package-name>
```

Popular packages:
- `gimp` - Image editor
- `inkscape` - Vector graphics editor
- `libreoffice` - Office suite
- `blender` - 3D creation suite
- `python3-pip` - Python package manager
- `nodejs` - JavaScript runtime
- `gcc` - C compiler

---

## 🗑️ Uninstallation

To remove Ubuntu from Termux:

```bash
cd modded-ubuntu
bash remove.sh
```

Then restart Termux.

---

## ⚙️ Architecture Support

| Architecture | CLI Support | GUI Support | Notes |
|-------------|-------------|-------------|-------|
| ARM64/aarch64 | ✅ | ✅ | Full support, recommended |
| ARMv7/armhf | ✅ | ✅ | Limited IDE support |
| x86_64 | ✅ | ✅ | Full support |
| x86/i686 | ✅ | ⚠️ | Limited support |

---

## 🐛 Troubleshooting

### VNC won't start
```bash
vncstop
rm -rf ~/.vnc/*.pid
vncstart
```

### Audio not working
```bash
pulseaudio --kill
bash ~/.sound
```

### Screen is blank
- Check VNC Viewer picture quality settings
- Try reconnecting
- Ensure VNC password is correct

### Package installation fails
```bash
sudo apt update
sudo apt --fix-broken install
sudo dpkg --configure -a
```

---

## 📱 Recommended VNC Viewers

- **VNC Viewer** by RealVNC (Recommended)
- **bVNC** - Free VNC viewer
- **RD Client** - Microsoft Remote Desktop

---

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest new features
- Submit pull requests
- Improve documentation

---

## 📄 License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Credits

**Created by:** [MersYeon](https://github.com/MersYeon)

- Based on [modded-ubuntu](https://github.com/modded-ubuntu/modded-ubuntu) project
- Uses [proot-distro](https://github.com/termux/proot-distro) from Termux
- XFCE4 Desktop Environment
- Ubuntu 22.04 LTS base system

---

## ⚠️ Disclaimer

This project is for educational purposes. Use at your own risk. The developers are not responsible for any damage caused to your device.

---

## 📞 Support

If you encounter issues:
1. Check the troubleshooting section
2. Search existing issues on GitHub
3. Create a new issue with detailed information

---

## 🌟 Star History

If you find this project useful, please give it a star! ⭐

---

<p align="center">Made with ❤️ by <b>MersYeon</b> for the Termux community</p>
