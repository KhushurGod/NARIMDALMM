# Zorin OS School Software Installer

Automated installer for 26+ school computers running Zorin OS. Installs educational software including graphics tools, office suite, programming environments, and multimedia applications.

## 🚀 Quick Install

**On each Zorin PC, open Terminal (Ctrl+Alt+T) and run:**

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR-USERNAME/zorin-school-installer/main/install.sh | bash
```

Or download and run:
```bash
wget https://raw.githubusercontent.com/YOUR-USERNAME/zorin-school-installer/main/install.sh
chmod +x install.sh
./install.sh
```

## 📦 Software Included

### Native Linux Applications
- **Graphics:** Pinta (Paint alternative), Krita (advanced), GIMP
- **Office Suite:** LibreOffice (Word, Excel, PowerPoint alternative)
- **Publishing:** Scribus (Publisher alternative)
- **Animation:** Pencil2D, Synfig Studio
- **Audio:** Audacity
- **Video:** Kdenlive, OpenShot
- **Programming:** Python with Turtle graphics

### Windows Applications (via Wine)
- **Flowgorithm** - Flowchart programming
- **Small Basic** - Microsoft programming language
- **Pivot Animator** - Stick figure animation
- **Unfreez** - GIF creator

## 💾 Offline Installation (USB Drive)

1. Download the repository as ZIP
2. Copy to USB drive
3. On each PC:
```bash
cd /media/YOUR-USB-NAME/zorin-school-installer-main
bash install-offline.sh
```

## 🔧 Manual Installation

If you prefer to install items individually:
```bash
# Graphics tools
sudo apt install pinta krita gimp

# Office suite
sudo apt install libreoffice

# Animation and video
sudo apt install pencil2d kdenlive openshot-qt audacity

# Programming
sudo apt install wine winetricks python3-turtle
```

## 📋 Requirements

- Zorin OS 16 or 17
- Internet connection (for online install)
- ~2GB free disk space
- Admin/sudo password

## 🆘 Troubleshooting

**"Permission denied" error:**
```bash
chmod +x install.sh
sudo bash install.sh
```

**Wine not working:**
```bash
sudo dpkg --add-architecture i386
sudo apt update
sudo apt install wine64 wine32
```

**Need to reinstall:**
```bash
curl -fsSL https://raw.githubusercontent.com/YOUR-USERNAME/zorin-school-installer/main/install.sh | bash
```

## 📝 What is "Connection Program"?

Please specify in an issue what this software is so we can add it.

## 🤝 Contributing

Found a bug or want to add software? Open an issue or pull request!

## 📄 License

MIT License - Free to use and modify
